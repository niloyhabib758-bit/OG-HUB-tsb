--// K1NG TECH (TSB) | Creator: BLOXPLAYSROBLOX | discord.gg/7byT575DP
--// YOU do 3 M1s + the jumping uppercut. When the uppercut connects it automatically: Shift Lock OFF -> front dash at the enemy -> Shift Lock ON
if _G.OG_K1ngStop then pcall(_G.OG_K1ngStop) end

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer

local Cfg = {
    Range = 40,        -- studs to look for the enemy
    On = true,
    Cooldown = 1.5,    -- seconds before it can trigger again
    UpDelay = 0.12,    -- your uppercut M1 -> shift lock off
    DashDelay = 0.06,  -- shift lock off -> front dash
    DashTime = 0.28,   -- front dash -> shift lock back on
}
local running, stopped = false, false

local function nearestEnemy()
    local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local best, bd = nil, Cfg.Range
    for _, m in ipairs((workspace:FindFirstChild("Live") or workspace):GetChildren()) do
        local r, h = m:FindFirstChild("HumanoidRootPart"), m:FindFirstChildOfClass("Humanoid")
        if m ~= player.Character and r and h and h.Health > 0 then
            local d = (r.Position - root.Position).Magnitude
            if d < bd then best, bd = r, d end
        end
    end
    return best
end

local function setShiftLock(on)
    pcall(function()
        UserSettings():GetService("UserGameSettings").RotationType = on and Enum.RotationType.CameraRelative or Enum.RotationType.MovementRelative
    end)
end

local function run()
    if running or stopped then return end
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local comm = char and char:FindFirstChild("Communicate")
    local target = nearestEnemy()
    if not (root and hum and comm and target) then return end
    running = true
    task.spawn(function()
        local VIM
        pcall(function() VIM = game:GetService("VirtualInputManager") end)
        local function key(down, k) if VIM then pcall(function() VIM:SendKeyEvent(down, k, false, game) end) end end
        local function face()
            if target.Parent and root.Parent then
                local p = Vector3.new(target.Position.X, root.Position.Y, target.Position.Z)
                if (p - root.Position).Magnitude > 0.1 then root.CFrame = CFrame.lookAt(root.Position, p) end
                local cam = workspace.CurrentCamera
                if cam then cam.CFrame = CFrame.lookAt(cam.CFrame.Position, cam.CFrame.Position + (target.Position - cam.CFrame.Position).Unit * 10) end
            end
        end
        -- you already did the 3 M1s + jumping uppercut yourself, so wait until it connects
        face()
        task.wait(Cfg.UpDelay)
        -- 1) shift lock OFF as soon as your uppercut connects
        setShiftLock(false)
        task.wait(Cfg.DashDelay)
        -- 2) front dash toward the enemy (camera points at them, W + Q)
        face()
        key(true, Enum.KeyCode.W)
        if VIM then
            key(true, Enum.KeyCode.Q)
            task.wait(0.05)
            key(false, Enum.KeyCode.Q)
        else
            pcall(function() comm:FireServer({Dash = Enum.KeyCode.W, Key = Enum.KeyCode.Q, Goal = "KeyPress"}) end)
        end
        task.wait(Cfg.DashTime)
        key(false, Enum.KeyCode.W)
        -- 3) shift lock back ON as the dash lands
        setShiftLock(true)
        face()
        running = false
    end)
end

-- detect YOUR jumping uppercut: an M1 sent by the game while you are in the air / holding jump
local lastTrig = 0
local function onM1()
    if not Cfg.On or running or stopped or tick() - lastTrig < Cfg.Cooldown then return end
    local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    local st = hum:GetState()
    local airborne = hum.FloorMaterial == Enum.Material.Air or st == Enum.HumanoidStateType.Jumping
        or st == Enum.HumanoidStateType.Freefall or hum.Jump or UIS:IsKeyDown(Enum.KeyCode.Space)
    if airborne and nearestEnemy() then
        lastTrig = tick()
        run()
    end
end
_G.OG_K1ngM1 = onM1
if hookmetamethod and getnamecallmethod and not _G.OG_K1ngHooked then
    _G.OG_K1ngHooked = true
    local old
    old = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
        if getnamecallmethod() == "FireServer" and typeof(self) == "Instance" and self.Name == "Communicate"
            and not (checkcaller and checkcaller()) then
            local data = ...
            if type(data) == "table" and data.Goal == "LeftClick" then
                local cb = _G.OG_K1ngM1
                if cb then task.defer(cb) end
            end
        end
        return old(self, ...)
    end))
end

--// ---------- small UI ----------
local parent = (gethui and gethui()) or game:GetService("CoreGui")
pcall(function() if parent:FindFirstChild("OG_K1ngTech") then parent.OG_K1ngTech:Destroy() end end)
local gui = Instance.new("ScreenGui")
gui.Name, gui.ResetOnSpawn, gui.DisplayOrder = "OG_K1ngTech", false, 999
if not pcall(function() gui.Parent = parent end) then gui.Parent = player:WaitForChild("PlayerGui") end

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.fromOffset(150, 0)
frame.AutomaticSize = Enum.AutomaticSize.Y
frame.Position = UDim2.new(0, 20, 0.4, 0)
frame.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
frame.BorderSizePixel = 0
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)
local st = Instance.new("UIStroke", frame) st.Color = Color3.fromRGB(236, 236, 240) st.Thickness = 1.5
local lay = Instance.new("UIListLayout", frame)
lay.Padding, lay.HorizontalAlignment = UDim.new(0, 5), Enum.HorizontalAlignment.Center
local pad = Instance.new("UIPadding", frame)
pad.PaddingTop, pad.PaddingBottom = UDim.new(0, 8), UDim.new(0, 8)

local function label(text, size, color, h, font)
    local l = Instance.new("TextLabel", frame)
    l.Size, l.BackgroundTransparency, l.Text = UDim2.new(1, 0, 0, h or 18), 1, text
    l.TextColor3, l.Font, l.TextSize = color or Color3.new(1, 1, 1), font or Enum.Font.GothamBold, size or 13
    return l
end
local function button(text, cb, color)
    local b = Instance.new("TextButton", frame)
    b.Size, b.BackgroundColor3, b.Text = UDim2.new(1, -16, 0, 30), color or Color3.fromRGB(46, 46, 52), text
    b.TextColor3, b.Font, b.TextSize = Color3.new(1, 1, 1), Enum.Font.GothamSemibold, 12
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    b.MouseButton1Click:Connect(function() cb(b) end)
    return b
end

local title = label("K1NG TECH", 13)
button("STATUS: ON", function(b)
    Cfg.On = not Cfg.On
    b.Text = "STATUS: " .. (Cfg.On and "ON" or "OFF")
    b.BackgroundColor3 = Cfg.On and Color3.fromRGB(60, 170, 90) or Color3.fromRGB(46, 46, 52)
end, Color3.fromRGB(60, 170, 90))
button("Copy Discord", function(b)
    if setclipboard then setclipboard("https://discord.gg/7byT575DP") b.Text = "Copied!" else b.Text = "No clipboard" end
    task.delay(1.5, function() b.Text = "Copy Discord" end)
end)
button("Destroy GUI", function() if _G.OG_K1ngStop then _G.OG_K1ngStop() end end)
label("Creator: BLOXPLAYSROBLOX", 11, Color3.fromRGB(175, 175, 184), 16, Enum.Font.Gotham)

do
    local dragging, start, orig
    title.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging, start, orig = true, i.Position, frame.Position
            i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then dragging = false end end)
        end
    end)
    UIS.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            local d = i.Position - start
            frame.Position = UDim2.new(orig.X.Scale, orig.X.Offset + d.X, orig.Y.Scale, orig.Y.Offset + d.Y)
        end
    end)
end

_G.OG_K1ngStop = function()
    stopped = true
    Cfg.On = false
    _G.OG_K1ngM1 = nil
    pcall(function() gui:Destroy() end)
    _G.OG_K1ngStop = nil
end
