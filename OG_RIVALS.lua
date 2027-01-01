--// OG HUB (RIVALS) | keyless | Creator: BLOXPLAYSROBLOX | discord.gg/7byT575DP
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")
local VIM = game:GetService("VirtualInputManager")
local CoreGui = game:GetService("CoreGui")
local lp = Players.LocalPlayer
local cam = Workspace.CurrentCamera

if _G.OG_RIVALS_Destroy then pcall(_G.OG_RIVALS_Destroy) end

local S = {
    Mode = "Player", -- Player / Dummy
    Aimbot = false, AimAlways = true, LockCenter = true, Wall = true, FOV = 150, Smooth = 0.6, Silent = false,
    Trigger = false, TrigMode = "Random", TrigRange = 150,
    Rage = false, RageTrig = false, RageMode = "Behind", RageDist = 4, BehindHeight = 0, AboveHeight = 8, RageFire = true, RageRate = 8,
    ESP = false, ESPColor = "Red", ESPR = 255, ESPG = 60, ESPB = 60,
    Noclip = false, Fly = false, FlySpeed = 60,
}
local conns, destroyed = {}, false
local function track(c) table.insert(conns, c) return c end

--// ================= LOGIC =================
local function alive(p)
    local c = p.Character
    local h = c and c:FindFirstChildOfClass("Humanoid")
    return c and h and h.Health > 0 and c:FindFirstChild("Head") and c:FindFirstChild("HumanoidRootPart")
end

local dummyCache, dummyT = {}, 0
local function getDummies()
    if tick() - dummyT > 1 then
        dummyT, dummyCache = tick(), {}
        for _, h in ipairs(Workspace:GetDescendants()) do
            if h:IsA("Humanoid") and h.Health > 0 then
                local m = h.Parent
                if m and m:IsA("Model") and not Players:GetPlayerFromCharacter(m) and m ~= lp.Character then
                    local head = m:FindFirstChild("Head") or m:FindFirstChild("HumanoidRootPart")
                    if head then table.insert(dummyCache, {h = h, head = head}) end
                end
            end
        end
    end
    return dummyCache
end

-- every valid enemy for the current mode: {m = model, head = part, root = part}
local function enemyModels()
    local out = {}
    if S.Mode == "Dummy" then
        for _, e in ipairs(getDummies()) do
            if e.h.Health > 0 and e.head.Parent then
                local m = e.h.Parent
                table.insert(out, {m = m, head = e.head, root = m:FindFirstChild("HumanoidRootPart") or e.head})
            end
        end
    else
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= lp and alive(p) and not (p.Team and lp.Team and p.Team == lp.Team) then
                table.insert(out, {m = p.Character, head = p.Character.Head, root = p.Character.HumanoidRootPart})
            end
        end
    end
    return out
end

local function visible(part)
    if not S.Wall then return true end
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Exclude
    rp.FilterDescendantsInstances = {lp.Character, part.Parent}
    return Workspace:Raycast(cam.CFrame.Position, part.Position - cam.CFrame.Position, rp) == nil
end

local function aimPos()
    return S.LockCenter and (cam.ViewportSize / 2) or UIS:GetMouseLocation()
end

local function getTarget()
    local best, bd = nil, S.FOV
    local mp = aimPos()
    for _, e in ipairs(enemyModels()) do
        local v, on = cam:WorldToViewportPoint(e.head.Position)
        if on then
            local d = (Vector2.new(v.X, v.Y) - mp).Magnitude
            if d < bd and visible(e.head) then best, bd = e.head, d end
        end
    end
    return best
end

local function fire()
    local ok = false
    if mouse1click then ok = pcall(mouse1click) end
    if not ok then
        local c = cam.ViewportSize / 2
        pcall(function()
            VIM:SendMouseButtonEvent(c.X, c.Y, 0, true, game, 0)
            task.wait(0.02)
            VIM:SendMouseButtonEvent(c.X, c.Y, 0, false, game, 0)
        end)
    end
end

-- FOV circle
local circle
pcall(function()
    circle = Drawing.new("Circle")
    circle.Thickness, circle.NumSides, circle.Color, circle.Filled = 1, 64, Color3.fromRGB(255, 255, 255), false
end)

-- aimbot
track(RunService.RenderStepped:Connect(function()
    cam = Workspace.CurrentCamera
    if circle then
        circle.Visible = (S.Aimbot or S.Silent)
        circle.Radius = S.FOV
        circle.Position = aimPos()
    end
    if S.Aimbot and not S.Rage and (S.AimAlways or UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)) then
        local t = getTarget()
        if t then cam.CFrame = cam.CFrame:Lerp(CFrame.lookAt(cam.CFrame.Position, t.Position), S.Smooth) end
    end
end))

-- silent aim + ragebot target (redirects raycasts; game specific)
local silentTarget, rageHead
track(RunService.Heartbeat:Connect(function()
    silentTarget = S.Silent and getTarget() or nil
end))
pcall(function()
    local old
    old = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
        local m = getnamecallmethod()
        local tgt = rageHead or silentTarget
        if not destroyed and tgt and not checkcaller() and self == Workspace then
            local a = {...}
            if m == "Raycast" and typeof(a[1]) == "Vector3" and typeof(a[2]) == "Vector3" then
                a[2] = (tgt.Position - a[1]).Unit * a[2].Magnitude
                return old(self, unpack(a))
            elseif (m == "FindPartOnRay" or m == "FindPartOnRayWithIgnoreList") and typeof(a[1]) == "Ray" then
                local r = a[1]
                a[1] = Ray.new(r.Origin, (tgt.Position - r.Origin).Unit * r.Direction.Magnitude)
                return old(self, unpack(a))
            end
        end
        return old(self, ...)
    end))
end)

-- ragebot: teleports behind / above the closest enemy, aims and fires
local rageModel, rageShot = nil, 0
track(RunService.Heartbeat:Connect(function()
    rageHead = nil
    if not S.Rage then rageModel = nil return end
    local root = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local list = enemyModels()
    local cur
    if rageModel then
        for _, e in ipairs(list) do if e.m == rageModel then cur = e break end end
    end
    if not cur then
        local bd = math.huge
        for _, e in ipairs(list) do
            local d = (e.root.Position - root.Position).Magnitude
            if d < bd then cur, bd = e, d end
        end
    end
    if not cur then rageModel = nil return end
    rageModel, rageHead = cur.m, cur.head
    local base = cur.root
    local pos
    if S.RageMode == "Above" then
        pos = base.Position + Vector3.new(0.05, S.AboveHeight, 0.05)
    else
        local look = Vector3.new(base.CFrame.LookVector.X, 0, base.CFrame.LookVector.Z)
        if look.Magnitude < 0.1 then look = Vector3.new(0, 0, -1) end
        pos = base.Position - look.Unit * S.RageDist + Vector3.new(0, S.BehindHeight, 0)
    end
    root.CFrame = CFrame.lookAt(pos, Vector3.new(cur.head.Position.X, pos.Y, cur.head.Position.Z) + Vector3.new(0.01, 0, 0))
    root.AssemblyLinearVelocity = Vector3.zero
    cam.CFrame = CFrame.lookAt(cam.CFrame.Position, cur.head.Position)
    if S.RageFire and not S.RageTrig and tick() - rageShot > 1 / S.RageRate then
        rageShot = tick()
        task.spawn(fire)
    end
end))

-- noclip
track(RunService.Stepped:Connect(function()
    if (S.Noclip or S.Rage) and lp.Character then
        for _, v in ipairs(lp.Character:GetDescendants()) do
            if v:IsA("BasePart") then v.CanCollide = false end
        end
    end
end))

-- fly
local bv, bg
local function stopFly()
    if bv then bv:Destroy() bv = nil end
    if bg then bg:Destroy() bg = nil end
    local h = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
    if h then h.PlatformStand = false end
end
track(RunService.RenderStepped:Connect(function()
    local c = lp.Character
    local root = c and c:FindFirstChild("HumanoidRootPart")
    local h = c and c:FindFirstChildOfClass("Humanoid")
    if not (S.Fly and not S.Rage and root and h) then
        if bv then stopFly() end
        return
    end
    if not bv then
        bv = Instance.new("BodyVelocity") bv.MaxForce = Vector3.new(1e9, 1e9, 1e9) bv.Velocity = Vector3.zero bv.Parent = root
        bg = Instance.new("BodyGyro") bg.MaxTorque = Vector3.new(1e9, 1e9, 1e9) bg.P = 9e4 bg.Parent = root
    end
    h.PlatformStand = true
    local d = Vector3.zero
    if UIS:IsKeyDown(Enum.KeyCode.W) then d += cam.CFrame.LookVector end
    if UIS:IsKeyDown(Enum.KeyCode.S) then d -= cam.CFrame.LookVector end
    if UIS:IsKeyDown(Enum.KeyCode.A) then d -= cam.CFrame.RightVector end
    if UIS:IsKeyDown(Enum.KeyCode.D) then d += cam.CFrame.RightVector end
    if UIS:IsKeyDown(Enum.KeyCode.Space) then d += Vector3.yAxis end
    if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then d -= Vector3.yAxis end
    if d.Magnitude == 0 and h.MoveDirection.Magnitude > 0 then
        local f = Vector3.new(cam.CFrame.LookVector.X, 0, cam.CFrame.LookVector.Z).Unit
        local r = Vector3.new(cam.CFrame.RightVector.X, 0, cam.CFrame.RightVector.Z).Unit
        d = cam.CFrame.LookVector * h.MoveDirection:Dot(f) + cam.CFrame.RightVector * h.MoveDirection:Dot(r)
    end
    bv.Velocity = d.Magnitude > 0 and d.Unit * S.FlySpeed or Vector3.zero
    bg.CFrame = cam.CFrame
end))

-- triggerbot
local lastShot, wantHead = 0, math.random() < 0.5
track(RunService.RenderStepped:Connect(function()
    if not (S.Trigger or (S.Rage and S.RageTrig)) or (S.Rage and not S.RageTrig) or tick() - lastShot < 0.12 or not lp.Character then return end
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Exclude
    rp.FilterDescendantsInstances = {lp.Character}
    local hit = Workspace:Raycast(cam.CFrame.Position, cam.CFrame.LookVector * S.TrigRange, rp)
    if not hit then return end
    local model = hit.Instance:FindFirstAncestorOfClass("Model")
    local hum = model and model:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return end
    local plr = Players:GetPlayerFromCharacter(model)
    if S.Mode == "Dummy" then
        if plr then return end
    else
        if not plr or (plr.Team and lp.Team and plr.Team == lp.Team) then return end
    end
    local isHead = hit.Instance.Name == "Head"
    local mode = S.TrigMode
    if (mode == "Head" and isHead) or (mode == "Body" and not isHead) or (mode == "Random" and isHead == wantHead) then
        lastShot = tick()
        wantHead = math.random() < 0.5
        task.spawn(fire)
    end
end))

-- ESP
local ESPCOLORS = {
    Red = Color3.fromRGB(255, 60, 60), Green = Color3.fromRGB(70, 220, 110), Blue = Color3.fromRGB(70, 130, 255),
    Purple = Color3.fromRGB(150, 90, 255), Yellow = Color3.fromRGB(255, 220, 60), White = Color3.fromRGB(255, 255, 255),
}
local espObjs, espT = {}, 0
local espHolder
local function clearESP() for m, h in pairs(espObjs) do h:Destroy() espObjs[m] = nil end end
track(RunService.RenderStepped:Connect(function()
    if not S.ESP then if next(espObjs) then clearESP() end return end
    local col
    if S.ESPColor == "Rainbow" then col = Color3.fromHSV((tick() * 0.25) % 1, 1, 1)
    elseif S.ESPColor == "Custom" then col = Color3.fromRGB(S.ESPR, S.ESPG, S.ESPB)
    else col = ESPCOLORS[S.ESPColor] end
    if tick() - espT > 0.4 then
        espT = tick()
        local want = {}
        for _, e in ipairs(enemyModels()) do want[e.m] = true end
        for m, h in pairs(espObjs) do if not want[m] or not m.Parent then h:Destroy() espObjs[m] = nil end end
        for m in pairs(want) do
            if not espObjs[m] then
                local h = Instance.new("Highlight")
                h.DepthMode, h.FillTransparency, h.OutlineTransparency, h.Adornee = Enum.HighlightDepthMode.AlwaysOnTop, 0.5, 0, m
                h.Parent = espHolder
                espObjs[m] = h
            end
        end
    end
    for _, h in pairs(espObjs) do h.FillColor, h.OutlineColor = col, col end
end))

--// ================= UI (same look as OG HUB TSB) =================
local THEME = {
    BG = Color3.fromRGB(34, 34, 38), SIDE = Color3.fromRGB(28, 28, 32), ROW = Color3.fromRGB(46, 46, 52),
    LINE = Color3.fromRGB(78, 78, 86), ACCENT = Color3.fromRGB(236, 236, 240), BLACK = Color3.fromRGB(8, 8, 10),
    TEXT = Color3.fromRGB(245, 245, 248), SUB = Color3.fromRGB(175, 175, 184), OFF = Color3.fromRGB(78, 78, 86),
}
local function new(class, props, parent)
    local o = Instance.new(class)
    for k, v in pairs(props) do o[k] = v end
    o.Parent = parent
    return o
end
local function corner(o, r) return new("UICorner", {CornerRadius = UDim.new(0, r or 6)}, o) end
local function stroke(o, col, th) return new("UIStroke", {Color = col, Thickness = th or 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, o) end
local orders = setmetatable({}, {__mode = "k"})
local function place(parent, inst)
    orders[parent] = (orders[parent] or 0) + 1
    inst.LayoutOrder = orders[parent]
    return inst
end
local function drag(handle, target)
    local dragging, start, orig
    handle.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging, start, orig = true, i.Position, target.Position
            i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then dragging = false end end)
        end
    end)
    track(UIS.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            local d = i.Position - start
            target.Position = UDim2.new(orig.X.Scale, orig.X.Offset + d.X, orig.Y.Scale, orig.Y.Offset + d.Y)
        end
    end))
end

local vp = cam and cam.ViewportSize or Vector2.new(800, 450)
local W = math.min(430, vp.X - 40)
local H = math.min(262, vp.Y - 60)
local SIDEBAR, TOP = 112, 40

local sg = Instance.new("ScreenGui")
sg.Name, sg.ResetOnSpawn, sg.IgnoreGuiInset, sg.DisplayOrder = "OG_RIVALS", false, true, 50
sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
local guiParent = (gethui and gethui()) or CoreGui
if not pcall(function() sg.Parent = guiParent end) then sg.Parent = lp:WaitForChild("PlayerGui") end
pcall(function() local o = guiParent:FindFirstChild("OG_RIVALS") if o and o ~= sg then o:Destroy() end end)
espHolder = new("Folder", {Name = "ESP"}, sg)

local main = new("Frame", {
    Name = "Main", Size = UDim2.new(0, W, 0, H), Position = UDim2.new(0.5, -W / 2, 0.5, -H / 2),
    BackgroundColor3 = Color3.fromRGB(38, 38, 42), BorderSizePixel = 0, ClipsDescendants = true,
}, sg)
corner(main, 18)
stroke(main, THEME.BLACK, 2)

local BG_ID = 102142071162715
local bgImage = new("ImageLabel", {
    Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Image = "rbxassetid://" .. BG_ID,
    ScaleType = Enum.ScaleType.Crop, ImageTransparency = 0.3,
}, main)
corner(bgImage, 18)
local tint = new("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0}, main)
corner(tint, 18)
new("UIGradient", {
    Rotation = 35,
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(34, 34, 38)),
        ColorSequenceKeypoint.new(0.6, Color3.fromRGB(88, 88, 96)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(215, 215, 220)),
    }),
    Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(0.6, 0.5), NumberSequenceKeypoint.new(1, 0.65),
    }),
}, tint)
task.spawn(function()
    task.wait(3)
    if not bgImage.Parent or bgImage.IsLoaded then return end
    pcall(function()
        for _, obj in ipairs(game:GetObjects("rbxassetid://" .. BG_ID)) do
            local list = {obj}
            for _, d in ipairs(obj:GetDescendants()) do table.insert(list, d) end
            for _, d in ipairs(list) do
                if d:IsA("Decal") or d:IsA("Texture") then bgImage.Image = d.Texture return end
                if d:IsA("ImageLabel") or d:IsA("ImageButton") then bgImage.Image = d.Image return end
            end
        end
    end)
end)

local function cornerLine(px, py, ox, oy, w, h)
    new("Frame", {Size = UDim2.new(0, w, 0, h), Position = UDim2.new(px, ox, py, oy), BackgroundColor3 = THEME.BLACK, BorderSizePixel = 0, ZIndex = 10}, main)
end
local CL = 22
cornerLine(0, 0, 0, 0, CL, 3); cornerLine(0, 0, 0, 0, 3, CL)
cornerLine(1, 0, -CL, 0, CL, 3); cornerLine(1, 0, -3, 0, 3, CL)
cornerLine(0, 1, 0, -3, CL, 3); cornerLine(0, 1, 0, -CL, 3, CL)
cornerLine(1, 1, -CL, -3, CL, 3); cornerLine(1, 1, -3, -CL, 3, CL)

local topbar = new("Frame", {Size = UDim2.new(1, 0, 0, TOP), BackgroundColor3 = THEME.BG, BackgroundTransparency = 0.35, BorderSizePixel = 0}, main)
new("TextLabel", {
    Size = UDim2.new(0, 190, 0, 18), Position = UDim2.new(0, 14, 0, 4), BackgroundTransparency = 1, Text = "OG HUB (RIVALS)",
    TextColor3 = THEME.TEXT, Font = Enum.Font.GothamBold, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left,
}, topbar)
new("TextLabel", {
    Size = UDim2.new(0, 190, 0, 12), Position = UDim2.new(0, 14, 0, 22), BackgroundTransparency = 1, Text = "Creator: BLOXPLAYSROBLOX",
    TextColor3 = THEME.SUB, Font = Enum.Font.Gotham, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left,
}, topbar)
local function topBtn(text, xOff)
    return new("TextButton", {
        Size = UDim2.new(0, 26, 0, 26), Position = UDim2.new(1, xOff, 0.5, -13), BackgroundTransparency = 1,
        Text = text, TextColor3 = THEME.TEXT, Font = Enum.Font.GothamBold, TextSize = 16,
    }, topbar)
end
local closeBtn, minBtn = topBtn("×", -32), topBtn("-", -60)
new("Frame", {Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), BackgroundColor3 = THEME.LINE, BorderSizePixel = 0}, topbar)
drag(topbar, main)

local side = new("Frame", {
    Size = UDim2.new(0, SIDEBAR, 1, -TOP), Position = UDim2.new(0, 0, 0, TOP),
    BackgroundColor3 = THEME.SIDE, BackgroundTransparency = 0.35, BorderSizePixel = 0,
}, main)
local sideList = new("ScrollingFrame", {
    Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
    ScrollBarImageColor3 = THEME.ACCENT, CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, side)
new("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, sideList)
new("UIPadding", {PaddingTop = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 10), PaddingBottom = UDim.new(0, 8)}, sideList)
local content = new("Frame", {Size = UDim2.new(1, -SIDEBAR, 1, -TOP), Position = UDim2.new(0, SIDEBAR, 0, TOP), BackgroundTransparency = 1}, main)
new("Frame", {Size = UDim2.new(0, 1, 1, -TOP), Position = UDim2.new(0, SIDEBAR, 0, TOP), BackgroundColor3 = THEME.LINE, BackgroundTransparency = 0.4, BorderSizePixel = 0}, main)

local toastLbl = new("TextLabel", {
    Size = UDim2.new(0, 200, 0, 24), Position = UDim2.new(0.5, -100 + SIDEBAR / 2, 1, -32),
    BackgroundColor3 = Color3.fromRGB(24, 24, 27), TextColor3 = THEME.TEXT, Font = Enum.Font.GothamSemibold,
    TextSize = 12, Visible = false, ZIndex = 20,
}, main)
corner(toastLbl, 12)
stroke(toastLbl, THEME.ACCENT, 1)
local toastId = 0
local function toast(msg)
    toastId += 1
    local id = toastId
    toastLbl.Text, toastLbl.Visible = msg, true
    task.delay(1.8, function() if toastId == id then toastLbl.Visible = false end end)
end

--// pages & tabs
local pages, tabButtons = {}, {}
local function newPage()
    local sf = new("ScrollingFrame", {
        Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
        ScrollBarImageColor3 = THEME.ACCENT, CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false,
    }, content)
    new("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, sf)
    new("UIPadding", {PaddingTop = UDim.new(0, 8), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 12), PaddingBottom = UDim.new(0, 40)}, sf)
    return sf
end
local function sideGroup(title)
    local g = {btns = {}, open = true}
    local hdr = new("TextButton", {
        Size = UDim2.new(1, 0, 0, 20), BackgroundTransparency = 1, Text = title, TextColor3 = THEME.SUB,
        Font = Enum.Font.GothamSemibold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, AutoButtonColor = false,
    }, sideList)
    place(sideList, hdr)
    local chev = new("TextLabel", {
        Size = UDim2.new(0, 16, 1, 0), Position = UDim2.new(1, -16, 0, 0), BackgroundTransparency = 1, Text = "v",
        TextColor3 = THEME.SUB, Font = Enum.Font.GothamBold, TextSize = 11,
    }, hdr)
    hdr.MouseButton1Click:Connect(function()
        g.open = not g.open
        chev.Text = g.open and "v" or ">"
        for _, b in ipairs(g.btns) do b.Visible = g.open end
    end)
    return g
end
local function selectTab(name)
    for n, pg in pairs(pages) do pg.Visible = (n == name) end
    for n, t in pairs(tabButtons) do
        local active = (n == name)
        t.btn.BackgroundTransparency = active and 0.15 or 1
        t.btn.TextColor3 = active and THEME.TEXT or THEME.SUB
        t.bar.Visible = active
        t.icon.TextColor3 = active and THEME.TEXT or THEME.SUB
    end
end
local function addTab(name, group, glyph)
    local pg = newPage()
    pages[name] = pg
    local btn = new("TextButton", {
        Size = UDim2.new(1, 0, 0, 32), BackgroundColor3 = Color3.fromRGB(92, 92, 100), BackgroundTransparency = 1,
        Text = "        " .. name, TextColor3 = THEME.SUB, Font = Enum.Font.GothamSemibold, TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left, AutoButtonColor = false,
    }, sideList)
    corner(btn, 12)
    place(sideList, btn)
    local bar = new("Frame", {Size = UDim2.new(0, 3, 0, 14), Position = UDim2.new(0, 0, 0.5, -7), BackgroundColor3 = THEME.ACCENT, BorderSizePixel = 0, Visible = false}, btn)
    corner(bar, 2)
    local icon = new("TextLabel", {
        Size = UDim2.new(0, 24, 1, 0), Position = UDim2.new(0, 9, 0, 0), BackgroundTransparency = 1, Text = glyph,
        TextColor3 = THEME.SUB, Font = Enum.Font.GothamBold, TextSize = 15,
    }, btn)
    tabButtons[name] = {btn = btn, bar = bar, icon = icon}
    table.insert(group.btns, btn)
    btn.MouseButton1Click:Connect(function() selectTab(name) end)
    return pg
end

--// components
local function section(page, text)
    place(page, new("TextLabel", {
        Size = UDim2.new(1, 0, 0, 18), BackgroundTransparency = 1, Text = string.upper(text), TextColor3 = THEME.SUB,
        Font = Enum.Font.GothamSemibold, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left,
    }, page))
end
local function row(page, text, desc, ctrlW)
    ctrlW = ctrlW or 64
    local hasDesc = desc ~= nil and desc ~= ""
    local f = new("Frame", {Size = UDim2.new(1, 0, 0, hasDesc and 50 or 38), BackgroundColor3 = THEME.ROW, BackgroundTransparency = 0.3, BorderSizePixel = 0}, page)
    corner(f, 12)
    stroke(f, THEME.LINE, 1)
    new("TextLabel", {
        Size = UDim2.new(1, -(ctrlW + 24), 0, 16), Position = UDim2.new(0, 12, 0, hasDesc and 6 or 11), BackgroundTransparency = 1,
        Text = text, TextColor3 = THEME.TEXT, Font = Enum.Font.GothamBold, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, f)
    if hasDesc then
        new("TextLabel", {
            Size = UDim2.new(1, -(ctrlW + 24), 0, 22), Position = UDim2.new(0, 12, 0, 23), BackgroundTransparency = 1,
            Text = desc, TextColor3 = THEME.SUB, Font = Enum.Font.Gotham, TextSize = 10, TextWrapped = true,
            TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
        }, f)
    end
    place(page, f)
    return f
end
local KNOB_ON, KNOB_OFF = Color3.fromRGB(34, 34, 38), Color3.fromRGB(215, 215, 220)
local function switchRow(page, text, key, desc, after)
    local r = row(page, text, desc, 50)
    local state = S[key]
    local btn = new("TextButton", {
        Size = UDim2.new(0, 40, 0, 22), Position = UDim2.new(1, -50, 0.5, -11),
        BackgroundColor3 = state and THEME.ACCENT or THEME.OFF, Text = "", AutoButtonColor = false,
    }, r)
    corner(btn, 11)
    local knob = new("Frame", {
        Size = UDim2.new(0, 16, 0, 16), Position = state and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8),
        BackgroundColor3 = state and KNOB_ON or KNOB_OFF, BorderSizePixel = 0,
    }, btn)
    corner(knob, 8)
    btn.MouseButton1Click:Connect(function()
        state = not state
        S[key] = state
        local ti = TweenInfo.new(0.15)
        TweenService:Create(btn, ti, {BackgroundColor3 = state and THEME.ACCENT or THEME.OFF}):Play()
        TweenService:Create(knob, ti, {
            Position = state and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8),
            BackgroundColor3 = state and KNOB_ON or KNOB_OFF,
        }):Play()
        if after then after(state) end
    end)
end
local function cycleRow(page, text, key, opts, fmtf, desc, after)
    local r = row(page, text, desc, 96)
    local i = table.find(opts, S[key]) or 1
    local b = new("TextButton", {
        Size = UDim2.new(0, 86, 0, 22), Position = UDim2.new(1, -94, 0.5, -11), BackgroundColor3 = THEME.OFF,
        Text = fmtf(opts[i]), TextColor3 = THEME.TEXT, Font = Enum.Font.GothamSemibold, TextSize = 11,
    }, r)
    corner(b, 8)
    b.MouseButton1Click:Connect(function()
        i = i % #opts + 1
        S[key] = opts[i]
        b.Text = fmtf(opts[i])
        if after then after(opts[i]) end
    end)
end
local function fmt(v) return tostring(math.floor(v * 1000 + 0.5) / 1000) end
local function sliderRow(page, text, desc, key, min, max, step)
    local r = row(page, text, desc, 160)
    local valBox = new("TextBox", {
        Size = UDim2.new(0, 38, 0, 20), Position = UDim2.new(1, -160, 0.5, -10), BackgroundTransparency = 1,
        Text = fmt(S[key]), TextColor3 = THEME.SUB, Font = Enum.Font.GothamSemibold, TextSize = 11, ClearTextOnFocus = false,
    }, r)
    local bar = new("Frame", {Size = UDim2.new(0, 78, 0, 4), Position = UDim2.new(1, -104, 0.5, -2), BackgroundColor3 = THEME.OFF, BorderSizePixel = 0}, r)
    corner(bar, 2)
    local fill = new("Frame", {Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = THEME.ACCENT, BorderSizePixel = 0}, bar)
    corner(fill, 2)
    local knob = new("Frame", {
        Size = UDim2.new(0, 16, 0, 16), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 0, 0.5, 0),
        BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 3,
    }, bar)
    corner(knob, 8)
    local hit = new("TextButton", {Size = UDim2.new(1, 24, 0, 30), Position = UDim2.new(0, -12, 0.5, -15), BackgroundTransparency = 1, Text = "", ZIndex = 4}, bar)
    local function visual(v)
        local a = math.clamp((v - min) / (max - min), 0, 1)
        fill.Size = UDim2.new(a, 0, 1, 0)
        knob.Position = UDim2.new(a, 0, 0.5, 0)
    end
    local function applyX(x)
        local a = math.clamp((x - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
        local v = math.floor((min + a * (max - min)) / step + 0.5) * step
        v = tonumber(string.format("%.4f", math.clamp(v, min, max)))
        S[key] = v
        visual(v)
        valBox.Text = fmt(v)
    end
    local sliding = false
    hit.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            sliding = true
            page.ScrollingEnabled = false
            applyX(input.Position.X)
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then sliding = false page.ScrollingEnabled = true end
            end)
        end
    end)
    track(UIS.InputChanged:Connect(function(input)
        if sliding and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            applyX(input.Position.X)
        end
    end))
    valBox.FocusLost:Connect(function()
        local v = tonumber(valBox.Text)
        if v then S[key] = math.clamp(v, min, max) visual(S[key]) end
        valBox.Text = fmt(S[key])
    end)
    visual(S[key])
end
local function buttonRow(page, labels)
    local f = new("Frame", {Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1}, page)
    place(page, f)
    local n = #labels
    for i, item in ipairs(labels) do
        local b = new("TextButton", {
            Size = UDim2.new(1 / n, -6, 1, 0), Position = UDim2.new((i - 1) / n, (i == 1) and 0 or 3, 0, 0),
            BackgroundColor3 = THEME.ROW, BackgroundTransparency = 0.25, Text = item[1], TextColor3 = THEME.TEXT,
            Font = Enum.Font.GothamBold, TextSize = 12,
        }, f)
        corner(b, 10)
        stroke(b, THEME.LINE, 1)
        b.MouseButton1Click:Connect(function() item[2](b) end)
    end
end
local id = function(v) return tostring(v) end

--// ---------- tabs ----------
local gCombat, gVisual, gPlayer, gMisc = sideGroup("Combat"), sideGroup("Visuals"), sideGroup("Player"), sideGroup("Misc")

local pAim = addTab("Aim", gCombat, "◎")
section(pAim, "Targeting")
cycleRow(pAim, "Target", "Mode", {"Player", "Dummy"}, id, "Player = real enemies, Dummy = NPCs only")
section(pAim, "Aimbot")
switchRow(pAim, "Aimbot", "Aimbot", "Locks your camera onto the target")
switchRow(pAim, "Aimbot Always On", "AimAlways", "Off = only while holding right mouse")
switchRow(pAim, "Lock Aimbot/Silent", "LockCenter", "Pins the FOV circle to the screen centre")
switchRow(pAim, "Wall Check", "Wall", "Only targets visible enemies")
sliderRow(pAim, "Aim FOV", "Circle size in pixels", "FOV", 30, 600, 5)
sliderRow(pAim, "Smoothness", "Higher = snappier lock", "Smooth", 0.05, 1, 0.01)
section(pAim, "Silent aim")
switchRow(pAim, "Silent Aim", "Silent", "Redirects your shots to the target")

local pTrig = addTab("Triggerbot", gCombat, "⌖")
section(pTrig, "Triggerbot")
switchRow(pTrig, "Triggerbot", "Trigger", "Fires when an enemy is under your crosshair")
cycleRow(pTrig, "Hit Mode", "TrigMode", {"Random", "Head", "Body"}, id, "Random re-rolls head / body every shot")
sliderRow(pTrig, "Range", "Max distance in studs", "TrigRange", 20, 500, 10)

local pRage = addTab("Ragebot", gCombat, "☠")
section(pRage, "Ragebot")
switchRow(pRage, "Ragebot", "Rage", "Teleports to the closest enemy, aims and fires")
cycleRow(pRage, "Position", "RageMode", {"Behind", "Above"}, id, "Behind the enemy, or on top of them")
switchRow(pRage, "Turn On Triggerbot", "RageTrig", "Ragebot fires through the triggerbot (uses its Hit Mode and Range)")
switchRow(pRage, "Auto Fire", "RageFire", "Shoots while the ragebot is on")
sliderRow(pRage, "Fire Rate", "Shots per second", "RageRate", 1, 20, 1)
section(pRage, "Behind mode")
sliderRow(pRage, "Distance", "How far behind the enemy", "RageDist", 1, 15, 0.5)
sliderRow(pRage, "Height", "Swipe to move up / down", "BehindHeight", -5, 15, 0.5)
section(pRage, "Above mode")
sliderRow(pRage, "Height", "How high above the enemy", "AboveHeight", 2, 40, 0.5)

local pEsp = addTab("ESP", gVisual, "◉")
section(pEsp, "ESP")
switchRow(pEsp, "ESP", "ESP", "Outlines enemies through walls", function(on) if not on then clearESP() end end)
cycleRow(pEsp, "Color", "ESPColor", {"Red", "Green", "Blue", "Purple", "Yellow", "White", "Rainbow", "Custom"}, id, "Pick a preset, Rainbow or Custom")
section(pEsp, "Custom color")
sliderRow(pEsp, "Red", nil, "ESPR", 0, 255, 1)
sliderRow(pEsp, "Green", nil, "ESPG", 0, 255, 1)
sliderRow(pEsp, "Blue", nil, "ESPB", 0, 255, 1)

local pMove = addTab("Movement", gPlayer, "»")
section(pMove, "Movement")
switchRow(pMove, "Noclip", "Noclip", "Walk through walls")
switchRow(pMove, "Fly", "Fly", "WASD + Space / Shift, joystick on mobile", function(on) if not on then stopFly() end end)
sliderRow(pMove, "Fly Speed", nil, "FlySpeed", 10, 250, 5)

local pMisc = addTab("Misc", gMisc, "★")
section(pMisc, "Unlock")
buttonRow(pMisc, {{"Unlock All (NOKS)", function(b)
    b.Text = "Loading..."
    task.spawn(function()
        local ok, err = pcall(function() loadstring(game:HttpGet("http://pastefy.app/hr6aouJe/raw"))() end)
        b.Text = ok and "Ran" or "Failed"
        if not ok then warn("[OG RIVALS] " .. tostring(err)) end
        task.delay(2, function() b.Text = "Unlock All (NOKS)" end)
    end)
end}})
section(pMisc, "Hub")
buttonRow(pMisc, {
    {"Copy Discord", function(b)
        if setclipboard then setclipboard("https://discord.gg/7byT575DP") toast("Discord link copied") else toast("No clipboard") end
    end},
    {"Destroy GUI", function() if _G.OG_RIVALS_Destroy then _G.OG_RIVALS_Destroy() end end},
})

selectTab("Aim")

--// floating OG button (show / hide)
local toggleBtn = new("TextButton", {
    Size = UDim2.fromOffset(44, 44), Position = UDim2.new(0, 12, 0.5, -22), BackgroundColor3 = Color3.fromRGB(28, 28, 32),
    Text = "OG", TextColor3 = THEME.TEXT, Font = Enum.Font.GothamBold, TextSize = 15, ZIndex = 30,
}, sg)
corner(toggleBtn, 22)
stroke(toggleBtn, THEME.ACCENT, 2)
drag(toggleBtn, toggleBtn)
toggleBtn.MouseButton1Click:Connect(function() main.Visible = not main.Visible end)
minBtn.MouseButton1Click:Connect(function() main.Visible = false end)
track(UIS.InputBegan:Connect(function(i, gp)
    if not gp and i.KeyCode == Enum.KeyCode.RightShift then main.Visible = not main.Visible end
end))

local function destroy()
    destroyed = true
    for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
    stopFly()
    clearESP()
    if circle then pcall(function() circle:Remove() end) end
    if sg then sg:Destroy() end
    _G.OG_RIVALS_Destroy = nil
end
_G.OG_RIVALS_Destroy = destroy
closeBtn.MouseButton1Click:Connect(destroy)
