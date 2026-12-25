--// OG HUB | Blox Fruits PvP (CentuDox-style UI)
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local VIM = game:GetService("VirtualInputManager")
local CoreGui = game:GetService("CoreGui")
local player = Players.LocalPlayer

local Config = {
    IconId = "rbxassetid://102142071162715", -- put an IMAGE asset id here (a Model id will not show)
    DiscordLink = "https://discord.gg/wdEKQjTMv",
    -- skill aim
    AimFOV = 150,
    AimRange = 400,
    AimPrediction = 0.1,
    -- camlock
    CamPrediction = 0.12,
    CamMaxDist = 150,
    FovColor = Color3.fromRGB(255, 255, 255),
    LockKey = Enum.KeyCode.L,
    ResetKey = Enum.KeyCode.P,
}

local connections = {}

-- remove an older copy
if _G.OG_HUB_Destroy then pcall(_G.OG_HUB_Destroy) end
pcall(function() local o = CoreGui:FindFirstChild("OG_HUB_BF") if o then o:Destroy() end end)

--// ---------- small helpers (ESP / FOV circle / camlock button) ----------
local THEME = {ACCENT = Color3.fromRGB(236, 236, 240)}
local function new(class, props, parent)
    local o = Instance.new(class)
    for k, v in pairs(props) do o[k] = v end
    o.Parent = parent
    return o
end
local function corner(o, r) return new("UICorner", {CornerRadius = UDim.new(0, r or 6)}, o) end
local function stroke(o, col, th)
    return new("UIStroke", {Color = col, Thickness = th or 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, o)
end
local function track(c) table.insert(connections, c) return c end

local sg = Instance.new("ScreenGui")
sg.Name = "OG_HUB_BF"
sg.ResetOnSpawn = false
sg.IgnoreGuiInset = true
sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
sg.DisplayOrder = 50
if not pcall(function() sg.Parent = CoreGui end) then
    sg.Parent = player:WaitForChild("PlayerGui")
end

local function toast(msg)
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {Title = "OG HUB", Text = msg, Duration = 2})
    end)
end

--// ---------- TARGETS (players only) ----------
local hubAlive = true
table.insert(connections, {Disconnect = function() hubAlive = false end})

local function alive(ch)
    if not ch or not ch.Parent then return false end
    local h = ch:FindFirstChildOfClass("Humanoid")
    return h ~= nil and h.Health > 0 and ch:FindFirstChild("HumanoidRootPart") ~= nil
end

local function otherPlayers()
    local list = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= player and alive(p.Character) then table.insert(list, p) end
    end
    return list
end

local function myRoot()
    return player.Character and player.Character:FindFirstChild("HumanoidRootPart")
end

local function nearestPlayer(maxDist)
    local r = myRoot()
    if not r then return nil end
    local best, bestD = nil, maxDist or math.huge
    for _, p in ipairs(otherPlayers()) do
        local d = (r.Position - p.Character.HumanoidRootPart.Position).Magnitude
        if d < bestD then best, bestD = p, d end
    end
    return best
end

--// ---------- ESP ----------
local ESP = {Enabled = false, NearestOnly = false, Highlight = true, Names = true, Distance = true, Health = true}
local espFolder = new("Folder", {Name = "OG_ESP"}, sg)
local espObjs = {} -- [player] = {...}

local function removeESP(p)
    local o = espObjs[p]
    if o then
        pcall(function() o.hl:Destroy() end)
        pcall(function() o.bb:Destroy() end)
        espObjs[p] = nil
    end
end
local function clearESP()
    for p in pairs(espObjs) do removeESP(p) end
end

local function createESP(ch)
    local hl = new("Highlight", {
        Adornee = ch, FillColor = THEME.ACCENT, FillTransparency = 0.6, OutlineColor = Color3.new(1, 1, 1),
        OutlineTransparency = 0.2, DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
    }, espFolder)
    local bb = new("BillboardGui", {
        Adornee = ch.HumanoidRootPart, Size = UDim2.new(0, 170, 0, 34), StudsOffset = Vector3.new(0, 3.6, 0), AlwaysOnTop = true,
    }, espFolder)
    local lbl = new("TextLabel", {
        Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, TextColor3 = Color3.new(1, 1, 1),
        TextStrokeTransparency = 0.4, Font = Enum.Font.GothamBold, TextSize = 12,
    }, bb)
    return {char = ch, hl = hl, bb = bb, lbl = lbl}
end

local espAcc = 0
track(RunService.Heartbeat:Connect(function(dt)
    espAcc = espAcc + dt
    if espAcc < 0.1 then return end
    espAcc = 0
    if not ESP.Enabled then return end
    local r = myRoot()
    local want = {}
    if ESP.NearestOnly then
        local n = nearestPlayer()
        if n then want[n] = true end
    else
        for _, p in ipairs(otherPlayers()) do want[p] = true end
    end
    for p in pairs(espObjs) do
        if not want[p] or not alive(p.Character) or espObjs[p].char ~= p.Character then removeESP(p) end
    end
    for p in pairs(want) do
        local ch = p.Character
        local o = espObjs[p]
        if not o then
            o = createESP(ch)
            espObjs[p] = o
        end
        local hum = ch:FindFirstChildOfClass("Humanoid")
        o.hl.Enabled = ESP.Highlight
        local lines = {}
        if ESP.Names then table.insert(lines, p.DisplayName) end
        local info = {}
        if ESP.Distance and r then table.insert(info, math.floor((r.Position - ch.HumanoidRootPart.Position).Magnitude) .. "m") end
        if ESP.Health and hum then table.insert(info, math.floor(hum.Health) .. " HP") end
        if #info > 0 then table.insert(lines, table.concat(info, "  ")) end
        o.lbl.Text = table.concat(lines, "\n")
        o.bb.Enabled = #lines > 0
    end
end))

--// ---------- CAMLOCK (always the nearest player) ----------
local Cam = {Enabled = false, Target = nil, Key = Enum.KeyCode.C}
Config.CamPrediction = Config.CamPrediction or 0.12
Config.CamMaxDist = Config.CamMaxDist or 150

track(RunService.RenderStepped:Connect(function()
    if not Cam.Enabled then return end
    local camera = workspace.CurrentCamera
    if not camera then return end
    local p = nearestPlayer(Config.CamMaxDist)
    Cam.Target = p and p.Character.HumanoidRootPart or nil
    local t = Cam.Target
    if t then
        local aim = t.Position + t.AssemblyLinearVelocity * Config.CamPrediction
        camera.CFrame = CFrame.lookAt(camera.CFrame.Position, aim)
    end
end))

--// ---------- AIMBOT + SILENT AIM (same method as the Blox Fruits Silent Aim script) ----------
local Aim = {Enabled = false, Head = false, ShowFOV = true}
local mouse = player:GetMouse()
local aimPart, aimPos = nil, nil
Aim.Locked, Aim.Candidate = nil, nil

local infoFrame = new("Frame", {
    Name = "OG_TargetInfo", Position = UDim2.new(0, 10, 0.3, 0), Size = UDim2.new(0, 190, 0, 44),
    BackgroundColor3 = Color3.fromRGB(24, 24, 28), BackgroundTransparency = 0.15, Visible = false,
}, sg)
corner(infoFrame, 8)
stroke(infoFrame, Color3.fromRGB(60, 60, 66), 1)
local infoText = new("TextLabel", {
    BackgroundTransparency = 1, Position = UDim2.new(0, 8, 0, 3), Size = UDim2.new(1, -16, 0, 22),
    Font = Enum.Font.GothamBold, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
    TextColor3 = Color3.new(1, 1, 1), Text = "Target | N/A",
}, infoFrame)
local infoBarBack = new("Frame", {
    Position = UDim2.new(0, 8, 1, -14), Size = UDim2.new(1, -16, 0, 6), BackgroundColor3 = Color3.fromRGB(60, 60, 66),
}, infoFrame)
corner(infoBarBack, 3)
local infoBar = new("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(0, 227, 110)}, infoBarBack)
corner(infoBar, 3)

local lockHL = new("Highlight", {
    Name = "OG_LockHL", FillColor = Color3.fromRGB(255, 30, 30), OutlineColor = Color3.fromRGB(255, 0, 0),
    FillTransparency = 0.4, OutlineTransparency = 0, DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
}, sg)

local function lockValid(p)
    local ch = p and p.Parent and p.Character
    local hum = ch and ch:FindFirstChildOfClass("Humanoid")
    return hum and hum.Health > 0 and ch:FindFirstChild("HumanoidRootPart")
end
function Aim.ToggleLock()
    if Aim.Locked then
        Aim.Locked = nil
    elseif Aim.Candidate then
        Aim.Locked = Aim.Candidate
    end
end
function Aim.Reset() Aim.Locked = nil end

local fovFrame = new("Frame", {
    Name = "OG_FOV", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0),
    Size = UDim2.new(0, 300, 0, 300), BackgroundTransparency = 1, Visible = false,
}, sg)
corner(fovFrame, 1000)
local fovStroke = stroke(fovFrame, Config.FovColor, 1.5)

-- target = the player closest to your cursor inside the FOV circle (L locks it, P resets)
track(RunService.RenderStepped:Connect(function()
    local d = Config.AimFOV * 2
    local ml = UIS:GetMouseLocation()
    fovFrame.Position = UDim2.fromOffset(ml.X, ml.Y)
    fovFrame.Size = UDim2.new(0, d, 0, d)
    fovStroke.Color = Config.FovColor
    fovFrame.Visible = Aim.Enabled and Aim.ShowFOV
    aimPart, aimPos = nil, nil
    if not Aim.Enabled then infoFrame.Visible = false lockHL.Adornee = nil return end
    local camera = workspace.CurrentCamera
    if not camera then return end
    local r = myRoot()
    local mpos = Vector2.new(mouse.X, mouse.Y)
    local bestD = Config.AimFOV
    local bestP
    for _, p in ipairs(otherPlayers()) do
        local ch = p.Character
        local part = (Aim.Head and ch:FindFirstChild("Head")) or ch.HumanoidRootPart
        local sp = camera:WorldToViewportPoint(part.Position)
        if sp.Z > 0 and (not r or (r.Position - part.Position).Magnitude <= Config.AimRange) then
            local dist = (Vector2.new(sp.X, sp.Y) - mpos).Magnitude
            if dist < bestD then
                bestD = dist
                aimPart = part
                bestP = p
            end
        end
    end
    Aim.Candidate = bestP
    if Aim.Locked then
        if lockValid(Aim.Locked) then
            local ch = Aim.Locked.Character
            aimPart = (Aim.Head and ch:FindFirstChild("Head")) or ch.HumanoidRootPart
            bestP = Aim.Locked
        else
            Aim.Locked = nil
        end
    end
    local shown = Aim.Locked or bestP
    infoFrame.Visible = shown ~= nil
    lockHL.Adornee = shown and shown.Character or nil
    lockHL.FillTransparency = Aim.Locked and 0.35 or 0.75
    if shown and shown.Character then
        local hum = shown.Character:FindFirstChildOfClass("Humanoid")
        infoText.Text = (Aim.Locked and "LOCKED | " or "Target | ") .. shown.Name
        if hum then infoBar.Size = UDim2.new(math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1), 0, 1, 0) end
    end
    if aimPart then aimPos = aimPart.Position + aimPart.AssemblyLinearVelocity * Config.AimPrediction end
end))

-- silent aim: every skill (RemoteEvent:FireServer with a position) is sent to the target
local hooked = false
local function redirectArgs(self, ...)
    if hubAlive and aimPos and typeof(self) == "Instance" and self.Name == "RemoteEvent" then
        local a1, a2 = ...
        if typeof(a1) == "Vector3" then
            return aimPos, select(2, ...)
        elseif a1 == "TAP" and typeof(a2) == "Vector3" then
            return a1, aimPos, select(3, ...)
        end
    end
    return ...
end
if hookmetamethod and newcclosure and checkcaller then
    hooked = pcall(function()
        local old
        old = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
            if not checkcaller() and getnamecallmethod() == "FireServer" then
                return old(self, redirectArgs(self, ...))
            end
            return old(self, ...)
        end))
    end)
elseif getrawmetatable and newcclosure and getnamecallmethod then
    hooked = pcall(function()
        local mt = getrawmetatable(game)
        local old = mt.__namecall
        setreadonly(mt, false)
        mt.__namecall = newcclosure(function(self, ...)
            if getnamecallmethod() == "FireServer" then
                return old(self, redirectArgs(self, ...))
            end
            return old(self, ...)
        end)
    end)
end

-- guns: a click shoots at the target
track(mouse.Button1Down:Connect(function()
    if not (hubAlive and Aim.Enabled and aimPos and aimPart) then return end
    pcall(function()
        local tool = player.Character and player.Character:FindFirstChildOfClass("Tool")
        local shoot = tool and tool:FindFirstChild("RemoteFunctionShoot")
        if shoot then shoot:InvokeServer(aimPos, aimPart) end
    end)
end))

--// ---------- MOVEMENT (fly / noclip / walkspeed / dash range) ----------
local Mov = {Fly = false, FlySpeed = 80, Noclip = false, WalkOn = false, WalkSpeed = 40, Dash = false, DashPower = 120}
local flyBV, flyBG
local dashUntil, dashDir = 0, Vector3.zero
Mov.JumpOn, Mov.JumpPower, Mov.InfJump, Mov.Water, Mov.Stamina, Mov.NoStun = false, 100, false, false, false, false
local staminaPeak, staminaObj = 0, nil
local waterPlane, waterOrig
local function setWater(on)
    local map = workspace:FindFirstChild("Map")
    local plane = map and map:FindFirstChild("WaterBase-Plane")
    if not plane then
        if on then toast("Water plane not found here") end
        return
    end
    waterPlane = plane
    waterOrig = waterOrig or plane.Size
    plane.Size = on and Vector3.new(waterOrig.X, 112, waterOrig.Z) or waterOrig
end

local function charParts()
    local ch = player.Character
    return ch, ch and ch:FindFirstChildOfClass("Humanoid"), ch and ch:FindFirstChild("HumanoidRootPart")
end
local function stopFly()
    if flyBV then flyBV:Destroy() flyBV = nil end
    if flyBG then flyBG:Destroy() flyBG = nil end
    local _, hum = charParts()
    if hum then hum.PlatformStand = false end
end
function Mov.Cleanup()
    Mov.Fly, Mov.Noclip, Mov.WalkOn, Mov.Dash = false, false, false, false
    Mov.JumpOn, Mov.InfJump, Mov.Stamina, Mov.NoStun = false, false, false, false
    pcall(setWater, false)
    local _, hum = charParts()
    if hum then hum.WalkSpeed = 16 hum.JumpPower = 50 end
    stopFly()
end
function Mov.DoDash()
    local _, hum, root = charParts()
    if not (hum and root) then return end
    local dir = hum.MoveDirection
    if dir.Magnitude < 0.1 then dir = Vector3.new(root.CFrame.LookVector.X, 0, root.CFrame.LookVector.Z) end
    dashDir = dir.Unit
    dashUntil = tick() + 0.22
end

track(RunService.Heartbeat:Connect(function()
    if not hubAlive then return end
    local ch, hum, root = charParts()
    if not (hum and root) then return end
    if Mov.WalkOn and not Mov.Fly then hum.WalkSpeed = Mov.WalkSpeed end
    if Mov.NoStun then
        local st = ch:FindFirstChild("Stun")
        if st and st:IsA("ValueBase") and st.Value ~= 0 and st.Value ~= false then
            pcall(function() st.Value = (typeof(st.Value) == "boolean") and false or 0 end)
        end
    end
    if Mov.Stamina then
        local en = ch:FindFirstChild("Energy")
        if en and (en:IsA("NumberValue") or en:IsA("IntValue")) then
            if en ~= staminaObj then staminaObj, staminaPeak = en, en.Value end
            if en.Value > staminaPeak then staminaPeak = en.Value end
            if en.Value < staminaPeak then en.Value = staminaPeak end
        end
    end
    if Mov.JumpOn then hum.UseJumpPower = true hum.JumpPower = Mov.JumpPower end
    if Mov.Fly then
        local cam = workspace.CurrentCamera
        if not flyBV or flyBV.Parent ~= root then
            stopFly()
            flyBV = Instance.new("BodyVelocity")
            flyBV.MaxForce = Vector3.new(1e9, 1e9, 1e9)
            flyBV.Velocity = Vector3.zero
            flyBV.Parent = root
            flyBG = Instance.new("BodyGyro")
            flyBG.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
            flyBG.P = 9000
            flyBG.Parent = root
        end
        hum.PlatformStand = true
        local look, right = cam.CFrame.LookVector, cam.CFrame.RightVector
        local fl = Vector3.new(look.X, 0, look.Z)
        local fr = Vector3.new(right.X, 0, right.Z)
        local md = hum.MoveDirection
        local v = Vector3.zero
        if fl.Magnitude > 0 and fr.Magnitude > 0 then
            v = look * md:Dot(fl.Unit) + right * md:Dot(fr.Unit)
        end
        if UIS:IsKeyDown(Enum.KeyCode.Space) then v += Vector3.yAxis end
        if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then v -= Vector3.yAxis end
        if v.Magnitude > 1 then v = v.Unit end
        flyBV.Velocity = v * Mov.FlySpeed
        flyBG.CFrame = cam.CFrame
    elseif flyBV then
        stopFly()
    end
    if tick() < dashUntil then
        local vy = root.AssemblyLinearVelocity.Y
        root.AssemblyLinearVelocity = Vector3.new(dashDir.X * Mov.DashPower, vy, dashDir.Z * Mov.DashPower)
    end
end))

track(RunService.Stepped:Connect(function()
    if not (hubAlive and (Mov.Noclip or Mov.Fly)) then return end
    local ch = player.Character
    if not ch then return end
    for _, v in ipairs(ch:GetDescendants()) do
        if v:IsA("BasePart") and v.CanCollide then v.CanCollide = false end
    end
end))

track(UIS.JumpRequest:Connect(function()
    if not (hubAlive and Mov.InfJump) then return end
    local _, hum = charParts()
    if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
end))

-- Q = dash key: adds extra distance to the dash
track(UIS.InputBegan:Connect(function(i, gpe)
    if gpe or not Mov.Dash then return end
    if i.KeyCode == Enum.KeyCode.Q then Mov.DoDash() end
end))

--// ---------- camlock floating button (tap to turn camlock off, drag to move) ----------
local camFloat
local camToggle
local fd = {drag = false, moved = false}
track(UIS.InputChanged:Connect(function(input)
    if fd.drag and camFloat and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local d = input.Position - fd.start
        if d.Magnitude > 8 then fd.moved = true end
        if fd.moved then
            camFloat.Position = UDim2.new(fd.pos.X.Scale, fd.pos.X.Offset + d.X, fd.pos.Y.Scale, fd.pos.Y.Offset + d.Y)
        end
    end
end))

local setCam
local function hideCamFloat()
    fd.drag = false
    if camFloat then camFloat:Destroy() camFloat = nil end
end
local function showCamFloat()
    if camFloat then return end
    camFloat = new("TextButton", {
        Size = UDim2.new(0, 64, 0, 64), Position = UDim2.new(0.8, 0, 0.5, -32), BackgroundColor3 = Color3.fromRGB(28, 28, 32),
        Text = "LOCK\nON", TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold, TextSize = 12,
        AutoButtonColor = false, ZIndex = 30,
    }, sg)
    corner(camFloat, 32)
    stroke(camFloat, THEME.ACCENT, 2)
    camFloat.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            fd.drag, fd.moved, fd.start, fd.pos = true, false, input.Position, camFloat.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    fd.drag = false
                    if not fd.moved then
                        setCam(false)
                        if camToggle then pcall(function() camToggle:Set(false) end) end
                    end
                end
            end)
        end
    end)
end
function setCam(v)
    Cam.Enabled = v
    Cam.Target = nil
    if v then showCamFloat() else hideCamFloat() end
end

--// ---------- CENTUDOX-STYLE UI (left panel, cyan edges, MENU button) ----------
local CYAN = Color3.fromRGB(235, 235, 235) -- accent (white)
local WHITE = Color3.fromRGB(255, 255, 255)
local order = 0
local function nextOrder() order += 1 return order end

local panel = new("Frame", {
    Name = "OG_Panel", Position = UDim2.new(0, 0, 0, 92), Size = UDim2.new(0, 285, 1, -170),
    BackgroundColor3 = Color3.fromRGB(8, 8, 8), BackgroundTransparency = 0.08, BorderSizePixel = 0, Active = true,
}, sg)
stroke(panel, CYAN, 1.5)
new("TextLabel", {
    BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 26), Font = Enum.Font.GothamBold, TextSize = 12,
    Text = "OG HUB  |  PvP", TextColor3 = Color3.fromRGB(255, 255, 255),
}, panel)
local list = new("ScrollingFrame", {
    Position = UDim2.new(0, 0, 0, 28), Size = UDim2.new(1, 0, 1, -28), BackgroundTransparency = 1, BorderSizePixel = 0,
    ScrollBarThickness = 2, ScrollBarImageColor3 = CYAN, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y,
}, panel)
new("UIListLayout", {Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder}, list)
new("UIPadding", {PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 8), PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 8)}, list)

local menuBtn = new("TextButton", {
    Name = "OG_Menu", Position = UDim2.new(0, 0, 0, 62), Size = UDim2.new(0, 78, 0, 24), Text = "MENU",
    Font = Enum.Font.GothamBlack, TextSize = 12, TextColor3 = CYAN, BackgroundColor3 = Color3.fromRGB(8, 8, 8),
    BackgroundTransparency = 0.1, AutoButtonColor = false, BorderSizePixel = 0,
}, sg)
corner(menuBtn, 4)
stroke(menuBtn, CYAN, 1.5)
new("ImageLabel", {
    BackgroundTransparency = 1, Image = "rbxassetid://10734887784", Position = UDim2.new(0, 6, 0.5, -7), Size = UDim2.new(0, 14, 0, 14),
}, menuBtn)
menuBtn.Text = "      MENU"
track(menuBtn.Activated:Connect(function() panel.Visible = not panel.Visible end))

local function mkRow(parent, h)
    local r = new("Frame", {
        Size = UDim2.new(1, 0, 0, h or 28), BackgroundColor3 = Color3.fromRGB(22, 22, 22),
        BackgroundTransparency = 0.2, BorderSizePixel = 0, LayoutOrder = nextOrder(),
    }, parent)
    corner(r, 4)
    stroke(r, CYAN, 1).Transparency = 0.75
    return r
end
local function overlayBtn(r)
    return new("TextButton", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "", AutoButtonColor = false}, r)
end

local Tab = {}
Tab.__index = Tab

function Tab:AddSection(t)
    local name = t[1]
    local header = new("TextButton", {
        Size = UDim2.new(1, 0, 0, 24), BackgroundColor3 = Color3.fromRGB(235, 235, 235), BackgroundTransparency = 0.88,
        BorderSizePixel = 0, Font = Enum.Font.GothamBlack, TextSize = 11, TextColor3 = Color3.fromRGB(255, 255, 255),
        TextXAlignment = Enum.TextXAlignment.Left,
        AutoButtonColor = false, LayoutOrder = nextOrder(), Text = "",
    }, list)
    corner(header, 4)
    new("UIPadding", {PaddingLeft = UDim.new(0, t[2] and 26 or 8)}, header)
    if t[2] then
        new("ImageLabel", {
            BackgroundTransparency = 1, Image = "rbxassetid://" .. tostring(t[2]), ImageColor3 = Color3.fromRGB(255, 255, 255),
            Position = UDim2.new(0, -20, 0.5, -7), Size = UDim2.new(0, 14, 0, 14),
        }, header)
    end
    local group = new("Frame", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1,
        LayoutOrder = nextOrder(),
    }, list)
    new("UIListLayout", {Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder}, group)
    local first = not self.started
    Tab.started = true
    group.Visible = first
    local function refresh() header.Text = (group.Visible and "\u{25BE} " or "\u{25B8} ") .. name end
    refresh()
    track(header.Activated:Connect(function() group.Visible = not group.Visible refresh() end))
    self.group = group
end

function Tab:AddToggle(o)
    local r = mkRow(self.group, 28)
    new("TextLabel", {
        BackgroundTransparency = 1, Position = UDim2.new(0, 6, 0, 0), Size = UDim2.new(1, -46, 1, 0), Text = o.Name,
        Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = WHITE, TextWrapped = true,
    }, r)
    local st = new("TextLabel", {
        BackgroundTransparency = 1, Position = UDim2.new(1, -40, 0, 0), Size = UDim2.new(0, 34, 1, 0), Text = "OFF",
        Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = Color3.fromRGB(110, 110, 110),
    }, r)
    local val = false
    local obj = {}
    local function apply(v, fire)
        val = v
        st.Text = v and "ON" or "OFF"
        st.TextColor3 = v and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(110, 110, 110)
        r.BackgroundColor3 = v and Color3.fromRGB(48, 48, 48) or Color3.fromRGB(22, 22, 22)
        local sk = r:FindFirstChildOfClass("UIStroke")
        if sk then sk.Transparency = v and 0.2 or 0.75 end
        if fire and o.Callback then task.spawn(o.Callback, v) end
    end
    function obj:Set(v) apply(v and true or false, true) end
    track(overlayBtn(r).Activated:Connect(function() apply(not val, true) end))
    apply(o.Default and true or false, o.Default and true or false)
    return obj
end

function Tab:AddButton(o)
    local r = mkRow(self.group, 28)
    new("TextLabel", {
        BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), Text = o[1] or o.Name,
        Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = WHITE, TextWrapped = true,
    }, r)
    local fn = o[2] or o.Callback
    track(overlayBtn(r).Activated:Connect(function() if fn then task.spawn(fn) end end))
end

function Tab:AddSlider(o)
    local r = mkRow(self.group, 38)
    local lbl = new("TextLabel", {
        BackgroundTransparency = 1, Position = UDim2.new(0, 6, 0, 2), Size = UDim2.new(1, -12, 0, 18), Text = "",
        Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = WHITE,
    }, r)
    local bar = new("Frame", {
        Position = UDim2.new(0, 10, 1, -12), Size = UDim2.new(1, -20, 0, 5), BackgroundColor3 = Color3.fromRGB(55, 55, 55),
        BorderSizePixel = 0,
    }, r)
    corner(bar, 3)
    local fill = new("Frame", {Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = CYAN, BorderSizePixel = 0}, bar)
    corner(fill, 3)
    local min, max, inc = o.Min, o.Max, o.Increase or 1
    local function show(v)
        fill.Size = UDim2.new(math.clamp((v - min) / (max - min), 0, 1), 0, 1, 0)
        lbl.Text = o.Name .. ": " .. tostring(v)
    end
    show(o.Default or min)
    local dragging = false
    local function fromX(x)
        local a = math.clamp((x - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
        local v = math.floor((min + (max - min) * a) / inc + 0.5) * inc
        v = tonumber(string.format("%.4f", math.clamp(v, min, max)))
        show(v)
        if o.Callback then task.spawn(o.Callback, v) end
    end
    local btn = overlayBtn(r)
    track(btn.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            list.ScrollingEnabled = false
            fromX(i.Position.X)
        end
    end))
    track(UIS.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            fromX(i.Position.X)
        end
    end))
    track(UIS.InputEnded:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
            dragging = false
            list.ScrollingEnabled = true
        end
    end))
end

local Window = {}
function Window:MakeTab() return setmetatable({}, Tab) end

local CombatTab = Window:MakeTab()
local MoveTab = Window:MakeTab()
local EspTab = Window:MakeTab()
local CamTab = Window:MakeTab()
local MiscTab = Window:MakeTab()

-- COMBAT
CombatTab:AddSection({"Aimbot (skill aim)", 10709818534})
CombatTab:AddToggle({Name = "Aimbot", Default = false, Callback = function(v)
    if v and not hooked then toast("Your executor can't do silent aim") end
    Aim.Enabled = v and hooked or false
end})
CombatTab:AddToggle({Name = "Aim at head", Default = false, Callback = function(v) Aim.Head = v end})
CombatTab:AddToggle({Name = "Show FOV circle", Default = true, Callback = function(v) Aim.ShowFOV = v end})
CombatTab:AddSlider({Name = "FOV (pixels around your cursor)", Min = 20, Max = 500, Increase = 5, Default = Config.AimFOV, Callback = function(v) Config.AimFOV = v end})
CombatTab:AddSlider({Name = "Aim Range", Min = 20, Max = 1000, Increase = 10, Default = Config.AimRange, Callback = function(v) Config.AimRange = v end})
CombatTab:AddSlider({Name = "Prediction", Min = 0, Max = 0.4, Increase = 0.01, Default = Config.AimPrediction, Callback = function(v) Config.AimPrediction = v end})
CombatTab:AddSection({"Lock-on (key L = lock / unlock, P = reset)", 10723434711})
CombatTab:AddButton({"Lock / Unlock target", function() Aim.ToggleLock() end})
CombatTab:AddButton({"Reset target", function() Aim.Reset() end})

-- MOVEMENT
MoveTab:AddSection({"Fly", 10734934585})
MoveTab:AddToggle({Name = "Fly (Space up / Ctrl down)", Default = false, Callback = function(v) Mov.Fly = v if not v then stopFly() end end})
MoveTab:AddSlider({Name = "Fly Speed", Min = 10, Max = 300, Increase = 5, Default = Mov.FlySpeed, Callback = function(v) Mov.FlySpeed = v end})
MoveTab:AddSection({"Noclip", 10723396107})
MoveTab:AddToggle({Name = "Noclip", Default = false, Callback = function(v) Mov.Noclip = v end})
MoveTab:AddSection({"Walk speed", 10723395708})
MoveTab:AddToggle({Name = "Walk Speed Changer", Default = false, Callback = function(v)
    Mov.WalkOn = v
    if not v then local _, hum = charParts() if hum then hum.WalkSpeed = 16 end end
end})
MoveTab:AddSlider({Name = "Walk Speed", Min = 16, Max = 250, Increase = 1, Default = Mov.WalkSpeed, Callback = function(v) Mov.WalkSpeed = v end})
MoveTab:AddSection({"Jump / Water", 10747376931})
MoveTab:AddToggle({Name = "Jump Boost", Default = false, Callback = function(v)
    Mov.JumpOn = v
    if not v then local _, hum = charParts() if hum then hum.JumpPower = 50 end end
end})
MoveTab:AddSlider({Name = "Jump Power", Min = 50, Max = 300, Increase = 5, Default = Mov.JumpPower, Callback = function(v) Mov.JumpPower = v end})
MoveTab:AddToggle({Name = "Infinite Jump", Default = false, Callback = function(v) Mov.InfJump = v end})
MoveTab:AddToggle({Name = "Water Walk", Default = false, Callback = function(v) Mov.Water = v setWater(v) end})
MoveTab:AddSection({"Stamina / Stun", 10709774640})
MoveTab:AddToggle({Name = "No Stun", Default = false, Callback = function(v) Mov.NoStun = v end})
MoveTab:AddToggle({Name = "Infinite Stamina", Default = false, Callback = function(v) Mov.Stamina = v staminaObj = nil end})
MoveTab:AddSection({"Dash range (key Q)", 10747382750})
MoveTab:AddToggle({Name = "Dash Range Modifier", Default = false, Callback = function(v) Mov.Dash = v end})
MoveTab:AddSlider({Name = "Dash Power", Min = 40, Max = 400, Increase = 5, Default = Mov.DashPower, Callback = function(v) Mov.DashPower = v end})
MoveTab:AddButton({"Dash now (mobile)", function() Mov.DoDash() end})

-- ESP
EspTab:AddSection({"Player ESP", 10723346959})
EspTab:AddToggle({Name = "ESP", Default = false, Callback = function(v)
    ESP.Enabled = v
    if not v then clearESP() end
end})
EspTab:AddToggle({Name = "Nearest only", Default = ESP.NearestOnly, Callback = function(v) ESP.NearestOnly = v end})
EspTab:AddToggle({Name = "Highlight", Default = ESP.Highlight, Callback = function(v) ESP.Highlight = v end})
EspTab:AddToggle({Name = "Names", Default = ESP.Names, Callback = function(v) ESP.Names = v end})
EspTab:AddToggle({Name = "Distance", Default = ESP.Distance, Callback = function(v) ESP.Distance = v end})
EspTab:AddToggle({Name = "Health", Default = ESP.Health, Callback = function(v) ESP.Health = v end})

-- CAMLOCK
CamTab:AddSection({"Camlock (nearest player, key C)", 10723434557})
camToggle = CamTab:AddToggle({Name = "Camlock", Default = false, Callback = function(v)
    if Cam.Enabled ~= v then setCam(v) end
end})
CamTab:AddSlider({Name = "Prediction", Min = 0, Max = 0.5, Increase = 0.01, Default = Config.CamPrediction, Callback = function(v) Config.CamPrediction = v end})
CamTab:AddSlider({Name = "Max Distance", Min = 10, Max = 500, Increase = 5, Default = Config.CamMaxDist, Callback = function(v) Config.CamMaxDist = v end})

-- SETTINGS
MiscTab:AddSection({"Discord", 10734888000})
MiscTab:AddButton({"Copy Discord Link", function()
    if setclipboard then
        setclipboard(Config.DiscordLink)
        toast("Discord link copied!")
    else
        toast(Config.DiscordLink)
    end
end})

local function destroyHub()
    hubAlive = false
    pcall(Mov.Cleanup)
    for _, c in ipairs(connections) do pcall(function() c:Disconnect() end) end
    connections = {}
    Cam.Enabled = false
    pcall(clearESP)
    pcall(function() sg:Destroy() end)
    _G.OG_HUB_Destroy = nil
end
MiscTab:AddSection({"Menu", 10734930466})
MiscTab:AddButton({"Execute Redz Hub", function()
    toast("Loading Redz Hub...")
    local ok, err = pcall(function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/tlredz/Scripts/refs/heads/main/main.luau"))()
    end)
    if not ok then
        warn("[OG HUB] Redz Hub failed: " .. tostring(err))
        toast("Redz Hub failed to load")
    end
end})
MiscTab:AddButton({"Destroy HUB", destroyHub})
_G.OG_HUB_Destroy = destroyHub

-- lock-on keys (L lock/unlock, P reset)
track(UIS.InputBegan:Connect(function(i, gpe)
    if gpe then return end
    if i.KeyCode == Config.LockKey then Aim.ToggleLock()
    elseif i.KeyCode == Config.ResetKey then Aim.Reset() end
end))

-- camlock key (C)
track(UIS.InputBegan:Connect(function(i, gpe)
    if gpe then return end
    if i.KeyCode == Cam.Key then
        local v = not Cam.Enabled
        setCam(v)
        if camToggle then pcall(function() camToggle:Set(v) end) end
    end
end))
