-- OG MM2 Coin Farm
-- Creator: BLOXPLAYSROBLOX
-- Discord: https://discord.gg/7byT575DP
if _G.OGMM2CoinStop then pcall(_G.OGMM2CoinStop) end

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

local State = {
    On = false,
    Speed = 25,          -- studs per second (lower = safer)
    ResetOnFull = false, -- reset your character when the coin bag is full
    BagFull = false,
    Alive = true,
}
local conns = {}

--------------------------------------------------------------------
-- helpers
--------------------------------------------------------------------
local function getRoot()
    local c = LocalPlayer.Character
    return c and c:FindFirstChild("HumanoidRootPart"), c and c:FindFirstChildOfClass("Humanoid")
end

local container
local function getContainer()
    if container and container.Parent then return container end
    container = nil
    for _, m in ipairs(workspace:GetChildren()) do
        local c = m:FindFirstChild("CoinContainer")
        if c then container = c return c end
    end
    -- deeper fallback
    for _, d in ipairs(workspace:GetDescendants()) do
        if d.Name == "CoinContainer" then container = d return d end
    end
    return nil
end

local function nearestCoin(root)
    local c = getContainer()
    if not c then return nil end
    local best, bd
    for _, coin in ipairs(c:GetChildren()) do
        if coin:IsA("BasePart") and coin.Parent then
            local d = (coin.Position - root.Position).Magnitude
            if not bd or d < bd then best, bd = coin, d end
        end
    end
    return best, bd
end

-- bag full / new round detection (remote names can differ, so this is best effort)
pcall(function()
    local gameplay = RS:FindFirstChild("Remotes") and RS.Remotes:FindFirstChild("Gameplay")
    if not gameplay then return end
    local collected = gameplay:FindFirstChild("CoinCollected")
    if collected and collected:IsA("RemoteEvent") then
        table.insert(conns, collected.OnClientEvent:Connect(function(_, current, max)
            if type(current) == "number" and type(max) == "number" and current >= max then
                State.BagFull = true
            end
        end))
    end
    local started = gameplay:FindFirstChild("CoinsStarted")
    if started and started:IsA("RemoteEvent") then
        table.insert(conns, started.OnClientEvent:Connect(function()
            State.BagFull = false
        end))
    end
end)

-- noclip while farming so the tween isn't blocked by walls
table.insert(conns, RunService.Stepped:Connect(function()
    if not State.On then return end
    local char = LocalPlayer.Character
    if not char then return end
    for _, p in ipairs(char:GetDescendants()) do
        if p:IsA("BasePart") and p.CanCollide then p.CanCollide = false end
    end
end))

--------------------------------------------------------------------
-- farm loop
--------------------------------------------------------------------
task.spawn(function()
    while State.Alive do
        task.wait(0.1)
        if State.On then
            local root, hum = getRoot()
            if root and hum and hum.Health > 0 then
                if State.BagFull then
                    if State.ResetOnFull then
                        State.BagFull = false
                        hum.Health = 0
                        task.wait(5)
                    end
                else
                    local coin, dist = nearestCoin(root)
                    if coin then
                        local t = math.max(dist / State.Speed, 0.05)
                        local tw = TweenService:Create(root, TweenInfo.new(t, Enum.EasingStyle.Linear), {CFrame = CFrame.new(coin.Position)})
                        tw:Play()
                        local t0 = tick()
                        while State.On and State.Alive and coin.Parent and tick() - t0 < t + 0.4 and hum.Health > 0 do
                            root.AssemblyLinearVelocity = Vector3.zero
                            RunService.Heartbeat:Wait()
                        end
                        pcall(function() tw:Cancel() end)
                        if coin.Parent and firetouchinterest then
                            pcall(function()
                                firetouchinterest(root, coin, 0)
                                firetouchinterest(root, coin, 1)
                            end)
                        end
                        task.wait(0.05)
                    else
                        task.wait(0.4) -- no coins right now (lobby / between rounds)
                    end
                end
            end
        end
    end
end)

--------------------------------------------------------------------
-- GUI
--------------------------------------------------------------------
local holder = (gethui and gethui()) or game:GetService("CoreGui")
pcall(function() local o = holder:FindFirstChild("OGMM2Coin_UI") if o then o:Destroy() end end)
local gui = Instance.new("ScreenGui")
gui.Name = "OGMM2Coin_UI"
gui.ResetOnSpawn = false
gui.DisplayOrder = 9999
if not pcall(function() gui.Parent = holder end) or not gui.Parent then
    gui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0, 200, 0, 176)
main.Position = UDim2.new(0.5, -100, 0.3, 0)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
main.BorderSizePixel = 0
Instance.new("UICorner", main)
local stroke = Instance.new("UIStroke", main)
stroke.Thickness = 2
stroke.Color = Color3.fromRGB(60, 60, 60)

local header = Instance.new("Frame", main)
header.Size = UDim2.new(1, 0, 0, 25)
header.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
Instance.new("UICorner", header)
local title = Instance.new("TextLabel", header)
title.Size = UDim2.new(1, 0, 1, 0)
title.BackgroundTransparency = 1
title.Text = "MM2 COIN FARM"
title.Font = Enum.Font.Michroma
title.TextSize = 11
title.TextColor3 = Color3.new(1, 1, 1)

local function btn(text, y, color, x, w)
    local b = Instance.new("TextButton", main)
    b.Size = UDim2.new(w or 0.9, 0, 0, 24)
    b.Position = UDim2.new(x or 0.05, 0, 0, y)
    b.Text = text
    b.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    b.TextColor3 = color or Color3.new(1, 1, 1)
    b.TextSize = 12
    b.Font = Enum.Font.SourceSansBold
    b.AutoButtonColor = false
    Instance.new("UICorner", b)
    return b
end

local status = btn("STATUS: OFF", 30, Color3.new(1, 0, 0))
status.MouseButton1Click:Connect(function()
    State.On = not State.On
    status.Text = State.On and "STATUS: ON" or "STATUS: OFF"
    status.TextColor3 = State.On and Color3.new(0, 1, 0) or Color3.new(1, 0, 0)
end)

local lbl = Instance.new("TextLabel", main)
lbl.Size = UDim2.new(0.9, 0, 0, 12)
lbl.Position = UDim2.new(0.05, 0, 0, 58)
lbl.BackgroundTransparency = 1
lbl.Text = "Speed (lower = safer)"
lbl.TextXAlignment = Enum.TextXAlignment.Left
lbl.Font = Enum.Font.SourceSansBold
lbl.TextSize = 10
lbl.TextColor3 = Color3.fromRGB(150, 150, 150)

local speeds = {{"Slow", 18}, {"Normal", 25}, {"Fast", 34}}
local sBtns = {}
local function paint()
    for i, b in ipairs(sBtns) do
        local on = State.Speed == speeds[i][2]
        b.BackgroundColor3 = on and Color3.fromRGB(236, 236, 240) or Color3.fromRGB(30, 30, 30)
        b.TextColor3 = on and Color3.fromRGB(20, 20, 20) or Color3.new(1, 1, 1)
    end
end
for i, s in ipairs(speeds) do
    local b = btn(s[1], 72, nil, 0.05 + (i - 1) * 0.31, 0.28)
    b.Size = UDim2.new(0.28, 0, 0, 22)
    b.TextSize = 11
    b.MouseButton1Click:Connect(function() State.Speed = s[2] paint() end)
    sBtns[i] = b
end
paint()

local resetBtn = btn("Reset when bag full: OFF", 100)
resetBtn.TextSize = 11
resetBtn.MouseButton1Click:Connect(function()
    State.ResetOnFull = not State.ResetOnFull
    resetBtn.Text = "Reset when bag full: " .. (State.ResetOnFull and "ON" or "OFF")
end)

local discordBtn = btn("Copy Discord", 128)
discordBtn.MouseButton1Click:Connect(function()
    local ok = pcall(function() setclipboard("https://discord.gg/7byT575DP") end)
    discordBtn.Text = ok and "Copied!" or "Link in console"
    if not ok then print("https://discord.gg/7byT575DP") end
    task.delay(1.2, function() discordBtn.Text = "Copy Discord" end)
end)

local destroyBtn = btn("Destroy GUI", 154, Color3.new(1, 0, 0))
destroyBtn.Position = UDim2.new(0.05, 0, 0, 154)
main.Size = UDim2.new(0, 200, 0, 196)
local credit = Instance.new("TextLabel", main)
credit.Size = UDim2.new(1, 0, 0, 14)
credit.Position = UDim2.new(0, 0, 0, 180)
credit.BackgroundTransparency = 1
credit.Text = "Creator: BLOXPLAYSROBLOX"
credit.TextSize = 10
credit.Font = Enum.Font.SourceSansBold
credit.TextColor3 = Color3.fromRGB(150, 150, 150)

-- drag
local dragging, dragStart, startPos
header.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        dragging, dragStart, startPos = true, i.Position, main.Position
        i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then dragging = false end end)
    end
end)
table.insert(conns, UIS.InputChanged:Connect(function(i)
    if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
        local d = i.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
    end
end))

local function stopAll()
    State.On, State.Alive = false, false
    for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
    pcall(function() gui:Destroy() end)
    _G.OGMM2CoinStop = nil
end
_G.OGMM2CoinStop = stopAll
destroyBtn.MouseButton1Click:Connect(stopAll)
