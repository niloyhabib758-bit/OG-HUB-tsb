--// OG HUB | Steal An Egg (Redz UI)
--// Egg tracker ESP, auto steal, auto hatch / plant, tween TP.
--// Movement is capped and uses random delays. No tricks on the game's own checks.
local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local StarterGui = game:GetService("StarterGui")
local UIS = game:GetService("UserInputService")
local LP = Players.LocalPlayer

local Config = {
    -- if the UI does not load, put a working redz library link here
    RedzLib = "https://raw.githubusercontent.com/tlredz/Library/refs/heads/main/redz-library-V5.lua",
    DiscordLink = "https://discord.gg/p4sksV45N",
    Speed = 120,         -- studs per second (kept low on purpose)
    StealGap = 2.0,      -- seconds between steals (+ a random bit)
    HatchGap = 3.0,
    EspMaxDist = 800,
}

local hubAlive = true
local connections = {}
local function track(c) table.insert(connections, c) return c end

if _G.OG_SAE_Destroy then pcall(_G.OG_SAE_Destroy) end

local function toast(msg)
    pcall(function() StarterGui:SetCore("SendNotification", {Title = "OG HUB", Text = msg, Duration = 2.5}) end)
end

local function guiParent()
    local p
    pcall(function() p = gethui and gethui() end)
    if not p then pcall(function() p = CoreGui end) end
    return p or LP:WaitForChild("PlayerGui")
end

--// ---------- game modules (read-only helpers the game itself uses) ----------
local EggState, PlotState, AreasData, AssetsData, EggToolDisplay, AreaEggSlotIdentity
pcall(function() EggState = require(RS.Client.EggState) end)
pcall(function() PlotState = require(RS.Client.PlotState) end)
pcall(function() AreasData = require(RS.Data.Areas) end)
pcall(function() AssetsData = require(RS.Data.Assets) end)
pcall(function() EggToolDisplay = require(RS.Shared.Eggs.EggToolDisplay) end)
pcall(function()
    AreaEggSlotIdentity = (RS:FindFirstChild("Shared") and RS.Shared:FindFirstChild("Util") and require(RS.Shared.Util.AreaEggSlotIdentity))
        or (RS:FindFirstChild("Util") and require(RS.Util.AreaEggSlotIdentity))
        or (RS:FindFirstChild("Shared") and RS.Shared:FindFirstChild("Utils") and require(RS.Shared.Utils.AreaEggSlotIdentity))
end)

local function findHRP() return LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") end
local function findHum() return LP.Character and LP.Character:FindFirstChildOfClass("Humanoid") end

--// ---------- rarity ----------
local RARITY_ORDER = {
    "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic", "Rainbow", "Cosmic",
    "Secret", "Eternal", "Superior", "Divine", "Titan",
}
local RARITY_SCORE = {
    Common = 100, Basic = 100, Uncommon = 200, SuperRare = 200, Celestial = 200, Rare = 300, Epic = 400,
    Legendary = 500, Mythic = 600, Mythical = 600, Prismatic = 600, Rainbow = 600, ["Squishy God"] = 600,
    BrainrotGod = 600, Cosmic = 700, Exclusive = 700, Admin = 700, Secret = 800, Exotic = 800,
    Eternal = 900, Limited = 900, Superior = 1000, Divine = 1000, Transcendent = 1000, Titan = 1100,
}

local function rarityOf(record)
    local function nameOf(r)
        return type(r) == "table" and (r.DisplayName or r._id or r.Name) or tostring(r)
    end
    local name
    if record.Rarity then
        name = nameOf(record.Rarity)
    else
        local cat = record.AssetCategory or record.Category or record.Name
        local dir = AssetsData and (AssetsData.Directory or AssetsData)
        local info = dir and cat and dir[cat]
        if info and info.Rarity then name = nameOf(info.Rarity) end
    end
    if not name then
        local adir = AreasData and (AreasData.Directory or AreasData)
        local area = adir and adir[record.AreaId]
        if area and area.Rarity then name = nameOf(area.Rarity) end
    end
    name = name or "Common"
    return name, RARITY_SCORE[name] or 100
end

local function isParasite(record, muts)
    return record.HasParasite == true
        or (type(muts) == "table" and (table.find(muts, "Parasite") ~= nil or table.find(muts, "Monstrous") ~= nil))
end

--// ---------- egg list ----------
local function readEggs()
    local out = {}
    if not (EggState and EggState.ReadFieldEggs) then return out end
    local ok, snap = pcall(EggState.ReadFieldEggs)
    if not ok or not snap or not snap.Records then return out end
    local hrp = findHRP()
    for _, rec in ipairs(snap.Records) do
        if rec.State == "Slot" and rec.BoundsCFrame then
            local rname, score = rarityOf(rec)
            local muts = rec.Mutations or {}
            local pos = rec.BoundsCFrame.Position
            local mutated = (type(muts) == "table" and #muts > 0) or isParasite(rec, muts)
            if mutated then score = score + 50 end
            table.insert(out, {
                record = rec, rarity = rname, score = score, muts = muts, mutated = mutated, pos = pos,
                name = rec.AssetCategory or "Egg", dist = hrp and (pos - hrp.Position).Magnitude or 0,
            })
        end
    end
    return out
end

--// ---------- state ----------
local State = {
    AutoSteal = false, AutoHatch = false, AutoPlant = true, MinRarity = "Common", RareOnly = false,
    EspOn = false, EspRareOnly = false, EspIcons = true, EspPanel = false,
    TweenOn = true, AntiAfk = true,
}
local function minScore() return RARITY_SCORE[State.MinRarity] or 100 end

--// ---------- movement (linear glide, capped speed) ----------
local ROAD_Z = -364.5 -- the long straight lane the zones sit on
local noclip = false
track(RunService.Stepped:Connect(function()
    if not noclip then return end
    local char = LP.Character
    if not char then return end
    for _, p in ipairs(char:GetDescendants()) do
        if p:IsA("BasePart") then p.CanCollide = false end
    end
end))

local function glide(target, speed)
    speed = math.clamp(tonumber(speed) or Config.Speed, 30, 400)
    local hrp = findHRP()
    if not hrp then return false end
    local total = (target - hrp.Position).Magnitude
    local t0 = os.clock()
    noclip = true
    while hubAlive do
        hrp = findHRP()
        if not hrp then noclip = false return false end
        local dt = RunService.Heartbeat:Wait()
        local pos = hrp.Position
        local to = target - pos
        local remain = to.Magnitude
        if remain < 1.5 then break end
        local step = math.min(speed * dt, remain)
        local newPos = pos + to.Unit * step
        hrp.CFrame = CFrame.new(newPos) * (hrp.CFrame - hrp.CFrame.Position)
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero
        if os.clock() - t0 > total / speed * 2 + 3 then break end
    end
    noclip = false
    return true
end

local function travel(targetPos, speed)
    local hrp = findHRP()
    if not hrp then return false end
    local s = hrp.Position
    local y = math.max(s.Y, targetPos.Y, 70.4)
    glide(Vector3.new(s.X, y, ROAD_Z), speed)
    glide(Vector3.new(targetPos.X, y, ROAD_Z), speed)
    glide(targetPos + Vector3.new(0, 1.2, 0), speed)
    return true
end

local function plotCenter()
    local plot = PlotState and PlotState.ResolvePlot and PlotState.ResolvePlot()
    local pt = plot and plot.CenterPoint
    if pt then
        local v = typeof(pt) == "Vector3" and pt or (pt:IsA("BasePart") and pt.Position)
        if v then return Vector3.new(v.X, math.max(v.Y, 70.4), v.Z) end
    end
    return Vector3.new(464.7, 70.4, -364.0)
end

--// ---------- carrying / planting / hatching ----------
local function isCarryingEgg()
    local pg = LP:FindFirstChildOfClass("PlayerGui")
    local dg = pg and pg:FindFirstChild("DropHeldEgg")
    if dg and dg.Enabled == true then return true end
    local char = LP.Character
    if char then
        for _, t in ipairs(char:GetChildren()) do
            if t:IsA("Tool") and EggToolDisplay and EggToolDisplay.IsEggTool and EggToolDisplay.IsEggTool(t) then return true end
            if t:IsA("Model") and (t:GetAttribute("Uid") or t:GetAttribute("AssetCategory")) then return true end
        end
    end
    return false
end

local function plantCarried()
    if not (EggState and EggState.PlantEgg and EggToolDisplay and EggToolDisplay.IsEggTool) then return 0 end
    local uids = {}
    local function scan(container)
        if not container then return end
        for _, t in ipairs(container:GetChildren()) do
            if t:IsA("Tool") and EggToolDisplay.IsEggTool(t) then
                local uid = EggToolDisplay.GetToolUid and EggToolDisplay.GetToolUid(t)
                if uid then table.insert(uids, uid) end
            end
        end
    end
    scan(LP.Character)
    scan(LP:FindFirstChild("Backpack"))
    local planted = 0
    for _, uid in ipairs(uids) do
        for _ = 1, 3 do
            local ok, res = pcall(function()
                return EggState.PlantEgg(uid, CFrame.new(math.random(-6, 6), 0, math.random(-6, 6)))
            end)
            if ok and res then planted = planted + 1 break end
            task.wait(0.15)
        end
    end
    return planted
end

local function hatchReady()
    if not (EggState and EggState.ReadOwnedEggs) then return 0 end
    local ok, snap = pcall(EggState.ReadOwnedEggs, LP.UserId)
    if not ok or not snap then return 0 end
    local records = snap.Records or snap
    local count = 0
    if typeof(records) ~= "table" then return 0 end
    for uid, data in pairs(records) do
        if typeof(data) == "table" then
            local ready = EggState.IsReadyToHatch and EggState.IsReadyToHatch(data) or (data.Placement ~= nil and not EggState.IsReadyToHatch)
            if ready then
                pcall(function()
                    if EggState.BeginHatch then EggState.BeginHatch(uid) end
                    task.wait(0.05 + math.random() * 0.1)
                    if EggState.FinishHatch then EggState.FinishHatch(uid) end
                    count = count + 1
                end)
                task.wait(0.2 + math.random() * 0.3)
            end
        end
    end
    return count
end

--// ---------- steal ----------
local ignored = {}
local function pickPrompt(near)
    for _, d in ipairs(workspace:GetDescendants()) do
        if d:IsA("ProximityPrompt") and d.Name == "CarryAreaEgg" and d.Enabled then
            local a, o = (d.ActionText or ""):lower(), (d.ObjectText or ""):lower()
            if not a:find("skip") and not a:find("robux") and not o:find("skip") and not o:find("robux") then
                local p = d.Parent
                if p and p:IsA("Attachment") then p = p.Parent end
                if p and p:IsA("BasePart") and (p.Position - near).Magnitude < 16 then return d end
            end
        end
    end
end

local function stealEgg(item)
    local rec = item.record
    if not rec or not rec.Uid then return false end
    local hrp = findHRP()
    if not hrp then return false end

    -- still there?
    local still = false
    for _, e in ipairs(readEggs()) do
        if e.record.Uid == rec.Uid then rec = e.record still = true break end
    end
    if not still then return false end

    travel(item.pos, Config.Speed)
    task.wait(0.35 + math.random() * 0.3)

    local slotKey
    if AreaEggSlotIdentity and AreaEggSlotIdentity.LooksLikeFirstAreaUid and AreaEggSlotIdentity.LooksLikeFirstAreaUid(rec.Uid) then
        slotKey = AreaEggSlotIdentity.SlotKey(rec.AreaId, rec.NestId)
    end
    local net = RS:FindFirstChild("Packages") and RS.Packages:FindFirstChild("Networking")
    local carryRemote = net and net:FindFirstChild("RF/EggWorld/AskFieldEggCarry")

    local carried = false
    local t0 = os.clock()
    while os.clock() - t0 < 3 and hubAlive and not carried do
        if carryRemote then pcall(function() carryRemote:InvokeServer({Uid = rec.Uid, FirstAreaSlotKey = slotKey}) end) end
        pcall(function() if EggState and EggState.CarryFieldEgg then EggState.CarryFieldEgg(rec.Uid, slotKey) end end)
        local pr = pickPrompt(item.pos)
        if pr then pcall(function() fireproximityprompt(pr) end) end
        task.wait(0.2 + math.random() * 0.15)
        carried = isCarryingEgg()
    end
    if not carried then
        ignored[rec.Uid] = os.clock()
        return false
    end

    -- run home
    local home = plotCenter()
    travel(home, Config.Speed)
    local t1 = os.clock()
    while os.clock() - t1 < 1.5 and isCarryingEgg() and hubAlive do task.wait(0.1) end
    if State.AutoPlant then
        task.wait(0.2 + math.random() * 0.2)
        plantCarried()
    end
    return true
end

local function bestEgg()
    local list = readEggs()
    local pick = {}
    for _, e in ipairs(list) do
        local ign = ignored[e.record.Uid] and os.clock() - ignored[e.record.Uid] < 20
        if not ign and e.score >= minScore() and (not State.RareOnly or e.mutated) then
            table.insert(pick, e)
        end
    end
    table.sort(pick, function(a, b)
        if a.score ~= b.score then return a.score > b.score end
        return a.dist < b.dist
    end)
    return pick[1]
end

local busy = false
task.spawn(function()
    while hubAlive do
        task.wait(0.3)
        if State.AutoSteal and not busy and findHRP() then
            busy = true
            pcall(function()
                if State.AutoHatch then hatchReady() end
                local e = bestEgg()
                if e then stealEgg(e) end
            end)
            busy = false
            task.wait(Config.StealGap + math.random() * 0.8)
        end
    end
end)

task.spawn(function()
    while hubAlive do
        task.wait(Config.HatchGap + math.random())
        if State.AutoHatch and not busy then pcall(hatchReady) end
    end
end)

--// ---------- ESP (billboards, no Drawing needed) ----------
local holder = Instance.new("Folder")
holder.Name = "OG_SAE_Esp"
pcall(function() holder.Parent = guiParent() end)
local billboards = {} -- [uid] = {part, gui, label, icon}

local function removeBillboard(uid)
    local b = billboards[uid]
    if b then pcall(function() b.part:Destroy() end) billboards[uid] = nil end
end
local function clearEsp()
    for uid in pairs(billboards) do removeBillboard(uid) end
end

local function iconFor(rec)
    local dir = AssetsData and (AssetsData.Directory or AssetsData)
    local info = dir and rec.AssetCategory and dir[rec.AssetCategory]
    return info and (info.Icon or (info.Egg and info.Egg.Icon)) or ""
end

task.spawn(function()
    while hubAlive do
        task.wait(0.35)
        if not State.EspOn then
            if next(billboards) then clearEsp() end
        else
            local seen = {}
            for _, e in ipairs(readEggs()) do
                if e.dist <= Config.EspMaxDist and (not State.EspRareOnly or e.mutated) then
                    local uid = e.record.Uid
                    seen[uid] = true
                    local b = billboards[uid]
                    if not b then
                        local part = Instance.new("Part")
                        part.Name = "Anchor" part.Size = Vector3.new(1, 1, 1) part.Transparency = 1
                        part.Anchored = true part.CanCollide = false part.CanQuery = false part.CanTouch = false
                        part.CFrame = CFrame.new(e.pos)
                        part.Parent = holder
                        local gui = Instance.new("BillboardGui")
                        gui.Size = UDim2.fromOffset(180, 44) gui.StudsOffset = Vector3.new(0, 3, 0) gui.AlwaysOnTop = true
                        gui.Adornee = part gui.Parent = part
                        local icon = Instance.new("ImageLabel")
                        icon.Size = UDim2.fromOffset(34, 34) icon.Position = UDim2.fromOffset(0, 5) icon.BackgroundTransparency = 1
                        icon.ScaleType = Enum.ScaleType.Fit icon.Parent = gui
                        local label = Instance.new("TextLabel")
                        label.Size = UDim2.new(1, -38, 1, 0) label.Position = UDim2.fromOffset(38, 0)
                        label.BackgroundTransparency = 1 label.Font = Enum.Font.GothamBold label.TextSize = 12
                        label.TextXAlignment = Enum.TextXAlignment.Left label.TextStrokeTransparency = 0.4
                        label.TextWrapped = true label.Parent = gui
                        b = {part = part, gui = gui, label = label, icon = icon}
                        billboards[uid] = b
                    end
                    local mutText = e.mutated and (" [" .. (type(e.muts) == "table" and table.concat(e.muts, ",") or "mutated") .. "]") or ""
                    b.label.Text = e.name .. " (" .. e.rarity .. ")" .. mutText .. "\n" .. math.floor(e.dist) .. " studs"
                    b.label.TextColor3 = e.mutated and Color3.fromRGB(255, 215, 90) or Color3.fromRGB(255, 255, 255)
                    b.part.CFrame = CFrame.new(e.pos)
                    local ic = State.EspIcons and iconFor(e.record) or ""
                    b.icon.Image = ic
                    b.icon.Visible = ic ~= ""
                end
            end
            for uid in pairs(billboards) do
                if not seen[uid] then removeBillboard(uid) end
            end
        end
    end
end)

--// ---------- egg list panel (small box, top left) ----------
local panelGui = Instance.new("ScreenGui")
panelGui.Name = "OG_SAE_Panel" panelGui.ResetOnSpawn = false panelGui.IgnoreGuiInset = true panelGui.Enabled = false
pcall(function() panelGui.Parent = guiParent() end)
local panel = Instance.new("TextLabel")
panel.Size = UDim2.fromOffset(230, 190) panel.Position = UDim2.new(0, 12, 0, 70)
panel.BackgroundColor3 = Color3.fromRGB(24, 24, 27) panel.BackgroundTransparency = 0.2
panel.TextColor3 = Color3.fromRGB(240, 240, 240) panel.Font = Enum.Font.Gotham panel.TextSize = 11
panel.TextXAlignment = Enum.TextXAlignment.Left panel.TextYAlignment = Enum.TextYAlignment.Top
panel.TextWrapped = false panel.Text = "" panel.Parent = panelGui
Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 10)
local pad = Instance.new("UIPadding", panel) pad.PaddingLeft = UDim.new(0, 8) pad.PaddingTop = UDim.new(0, 6)

task.spawn(function()
    while hubAlive do
        task.wait(1)
        if State.EspPanel then
            panelGui.Enabled = true
            local list = readEggs()
            table.sort(list, function(a, b) if a.score ~= b.score then return a.score > b.score end return a.dist < b.dist end)
            local lines = {"Eggs right now: " .. #list}
            for i = 1, math.min(#list, 9) do
                local e = list[i]
                lines[#lines + 1] = string.format("%s (%s)%s  %dm", e.name, e.rarity, e.mutated and " *" or "", math.floor(e.dist))
            end
            panel.Text = table.concat(lines, "\n")
        else
            panelGui.Enabled = false
        end
    end
end)

--// ---------- tween TP (save point) ----------
local savedPoint
local function tweenToPoint()
    if not State.TweenOn then toast("Tween TP is off") return end
    if not savedPoint then toast("Save a point first") return end
    task.spawn(function()
        local hrp = findHRP()
        if hrp then glide(savedPoint.Position, Config.Speed) end
    end)
end

--// ---------- anti afk ----------
track(LP.Idled:Connect(function()
    if not State.AntiAfk then return end
    pcall(function()
        local vu = game:GetService("VirtualUser")
        vu:CaptureController()
        vu:ClickButton2(Vector2.new())
    end)
end))

--// ---------- REDZ UI ----------
local okLib, redzlib = pcall(function() return loadstring(game:HttpGet(Config.RedzLib))() end)
if not okLib or type(redzlib) ~= "table" then
    warn("[OG HUB] could not load the redz library: " .. tostring(redzlib))
    toast("UI library failed to load")
    hubAlive = false
    return
end

local Window = redzlib:MakeWindow({Title = "OG HUB : Steal An Egg", SubTitle = "by bloxplays", SaveFolder = "OG_HUB_SAE.lua"})
pcall(function()
    Window:AddMinimizeButton({
        Button = {Image = "rbxassetid://102142071162715", BackgroundTransparency = 0},
        Corner = {CornerRadius = UDim.new(35, 1)},
    })
end)

local EggTab = Window:MakeTab({"Eggs", "egg"})
local EspTab = Window:MakeTab({"Egg ESP", "eye"})
local MoveTab = Window:MakeTab({"Tween TP", "navigation"})
local MiscTab = Window:MakeTab({"Settings", "settings"})
pcall(function() Window:SelectTab(EggTab) end)

-- EGGS
EggTab:AddSection({"Auto Steal"})
EggTab:AddToggle({Name = "Auto Steal Eggs", Default = false, Callback = function(v) State.AutoSteal = v end})
EggTab:AddDropdown({Name = "Minimum rarity", Options = RARITY_ORDER, Default = "Common", Callback = function(v)
    if type(v) == "string" then State.MinRarity = v end
end})
EggTab:AddToggle({Name = "Mutated / rare eggs only", Default = false, Callback = function(v) State.RareOnly = v end})
EggTab:AddSlider({Name = "Travel speed (studs/s)", Min = 50, Max = 300, Increase = 10, Default = Config.Speed, Callback = function(v) Config.Speed = v end})
EggTab:AddSlider({Name = "Steal gap (seconds)", Min = 1, Max = 10, Increase = 0.5, Default = Config.StealGap, Callback = function(v) Config.StealGap = v end})
EggTab:AddButton({"Steal best egg once", function()
    if busy then toast("Already running") return end
    task.spawn(function()
        busy = true
        pcall(function()
            local e = bestEgg()
            if e then stealEgg(e) else toast("No matching egg") end
        end)
        busy = false
    end)
end})
EggTab:AddSection({"Hatch and plant"})
EggTab:AddToggle({Name = "Auto Hatch Ready Eggs", Default = false, Callback = function(v) State.AutoHatch = v end})
EggTab:AddToggle({Name = "Auto Plant after steal", Default = true, Callback = function(v) State.AutoPlant = v end})
EggTab:AddButton({"Hatch all ready eggs now", function()
    task.spawn(function() toast("Hatched " .. tostring(hatchReady())) end)
end})
EggTab:AddButton({"Plant carried eggs now", function()
    task.spawn(function() toast("Planted " .. tostring(plantCarried())) end)
end})

-- EGG ESP
EspTab:AddSection({"Egg Tracker"})
EspTab:AddToggle({Name = "Egg ESP", Default = false, Callback = function(v)
    State.EspOn = v
    if not v then clearEsp() end
end})
EspTab:AddToggle({Name = "Show egg list box", Default = false, Callback = function(v) State.EspPanel = v end})
EspTab:AddToggle({Name = "Show pet icons", Default = true, Callback = function(v) State.EspIcons = v end})
EspTab:AddToggle({Name = "Mutated / rare eggs only", Default = false, Callback = function(v) State.EspRareOnly = v end})
EspTab:AddSlider({Name = "Max distance", Min = 100, Max = 2500, Increase = 50, Default = Config.EspMaxDist, Callback = function(v) Config.EspMaxDist = v end})

-- TWEEN TP
MoveTab:AddSection({"Save point and glide"})
MoveTab:AddToggle({Name = "Tween TP", Default = true, Callback = function(v) State.TweenOn = v end})
MoveTab:AddButton({"Save point", function()
    local hrp = findHRP()
    if hrp then savedPoint = hrp.CFrame toast("Point saved") else toast("Character not ready") end
end})
MoveTab:AddButton({"Tween to point", tweenToPoint})
MoveTab:AddButton({"Tween to my base", function()
    if not State.TweenOn then toast("Tween TP is off") return end
    task.spawn(function() travel(plotCenter(), Config.Speed) end)
end})
MoveTab:AddParagraph({"Speed", "Uses the same travel speed slider as the Eggs tab. Lower is safer."})

-- SETTINGS
MiscTab:AddSection({"Misc"})
MiscTab:AddToggle({Name = "Anti AFK", Default = true, Callback = function(v) State.AntiAfk = v end})
MiscTab:AddButton({"Copy Discord Link", function()
    if setclipboard then setclipboard(Config.DiscordLink) toast("Discord link copied!") else toast(Config.DiscordLink) end
end})

local function destroyHub()
    hubAlive = false
    State.AutoSteal = false
    noclip = false
    for _, c in ipairs(connections) do pcall(function() c:Disconnect() end) end
    connections = {}
    pcall(clearEsp)
    pcall(function() holder:Destroy() end)
    pcall(function() panelGui:Destroy() end)
    pcall(function() redzlib:Destroy() end)
    pcall(function()
        for _, g in ipairs(guiParent():GetChildren()) do
            if g:IsA("ScreenGui") and string.find(string.lower(g.Name), "redz") then g:Destroy() end
        end
    end)
    _G.OG_SAE_Destroy = nil
end
MiscTab:AddButton({"Destroy HUB", destroyHub})
_G.OG_SAE_Destroy = destroyHub
