local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local Stats = game:GetService("Stats")
local player = Players.LocalPlayer

local Config = {
    Enabled = true,
    DashDuration = 0.6,
    Delay = 0.22,
    NoclipEnabled = true,
    TweenBackDist = 6,
    TweenSpeed = 1,
    NoclipRange = 10,
    AimRange = 10,
    -- CÁC THÔNG SỐ GIỮ NGUYÊN
    Angle1 = 0,
    Angle2 = 85,
    Angle3 = 179,
    Angle4 = 70,
    TwistDelay = 0.08,
    MenuKey = Enum.KeyCode.L,
    DiscordLink = "https://discord.gg/wdEKQjTMv" -- copied by the Settings tab button
}

--// ================= SCRIPT SLOTS =================
--// Paste your scripts between the [[ ]] brackets later.
--// Leave empty and the button will show "NO SCRIPT SET".
local Scripts = {
    NoCDDash = [==[
local P = game:GetService("Players")
local RS = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local p = P.LocalPlayer

local sg = Instance.new("ScreenGui")
sg.Name = "CustomDash"
sg.ResetOnSpawn = false
pcall(function() sg.Parent = game:GetService("CoreGui") end)
if not sg.Parent then sg.Parent = p:WaitForChild("PlayerGui") end

local tb = Instance.new("TextButton")
tb.Size = UDim2.new(0, 120, 0, 35)
tb.Position = UDim2.new(0.5, -60, 0, 20)
tb.BackgroundColor3 = Color3.fromRGB(150, 50, 50)
tb.TextColor3 = Color3.new(1, 1, 1)
tb.Font = Enum.Font.GothamBold
tb.TextScaled = true
tb.Text = "Dash: OFF"
tb.Parent = sg
Instance.new("UICorner", tb).CornerRadius = UDim.new(0.2, 0)

local cOn = false
tb.MouseButton1Click:Connect(function()
    cOn = not cOn
    tb.Text = cOn and "Dash: ON" or "Dash: OFF"
    tb.BackgroundColor3 = cOn and Color3.fromRGB(50, 150, 50) or Color3.fromRGB(150, 50, 50)
end)

local isD = false

local function pAnim(id)
    local c = p.Character
    local h = c and c:FindFirstChild("Humanoid")
    if h then
        local a = Instance.new("Animation")
        a.AnimationId = "rbxassetid://" .. id
        local tr = h:LoadAnimation(a)
        tr.Priority = Enum.AnimationPriority.Action4
        tr:Play()
        return tr
    end
end

local function linDash(r, bv, dirF, dist, t)
    local st = os.clock()
    local spd = (2 * dist) / t
    while true do
        if not r or not r.Parent or not bv or not bv.Parent then break end
        local el = os.clock() - st
        if el >= t then break end
        bv.Velocity = dirF() * (spd * (1 - (el / t)))
        RS.Heartbeat:Wait()
    end
    bv.Velocity = Vector3.zero
end

local function dDash()
    if isD then return end
    local c = p.Character
    local r = c and c:FindFirstChild("HumanoidRootPart")
    local h = c and c:FindFirstChild("Humanoid")
    if not r or not h or h.Health <= 0 then return end

    local rDir = r.CFrame:VectorToObjectSpace(h.MoveDirection)
    local dTyp
    if rDir.Z > 0.5 then dTyp = "B"
    elseif rDir.X < -0.5 then dTyp = "L"
    elseif rDir.X > 0.5 then dTyp = "R"
    else return end -- Bỏ qua lướt tới, nhường lại cơ chế gốc của game

    isD = true
    local bv = Instance.new("BodyVelocity")
    bv.MaxForce = Vector3.new(1e5, 0, 1e5)
    bv.Velocity = Vector3.zero
    bv.Parent = r

    if dTyp == "L" then
        pAnim("10480796021")
        linDash(r, bv, function() return -r.CFrame.RightVector end, 30, 0.3)
        task.wait(0.1)
    elseif dTyp == "R" then
        pAnim("10480793962")
        linDash(r, bv, function() return r.CFrame.RightVector end, 30, 0.3)
        task.wait(0.1)
    elseif dTyp == "B" then
        pAnim("10491993682")
        local spd = 20 / 0.35
        local up = RS.Heartbeat:Connect(function() bv.Velocity = -r.CFrame.LookVector * spd end)
        task.wait(0.35)
        if up then up:Disconnect() end
        bv.Velocity = Vector3.zero
        task.wait(0.1)
        up = RS.Heartbeat:Connect(function() bv.Velocity = -r.CFrame.LookVector * spd end)
        task.wait(0.35)
        if up then up:Disconnect() end
    end

    if bv then bv:Destroy() end
    isD = false
end

UIS.InputBegan:Connect(function(i, gp)
    if i.KeyCode == Enum.KeyCode.Q then
        if cOn then dDash() end
        return
    end

    if (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1) and cOn then
        local pg = p:FindFirstChild("PlayerGui")
        if not pg then return end

        for _, gui in pairs(pg:GetDescendants()) do
            if gui.Name == "DashButton" and gui:IsA("GuiObject") and gui.Visible and gui.AbsoluteSize.X > 0 then
                local pos, bPos, bSz = i.Position, gui.AbsolutePosition, gui.AbsoluteSize
                if pos.X >= bPos.X and pos.X <= (bPos.X + bSz.X) and pos.Y >= bPos.Y and pos.Y <= (bPos.Y + bSz.Y) then
                    dDash()
                    break
                end
            end
        end
    end
end)
    ]==],
    -- Loads the full Combat GUI from its raw ScriptBlox link when you click the button
    CombatGUI = [==[
https://scriptblox.com/raw/The-Strongest-Battlegrounds-Combat-Gui-72274
    ]==],
    SupaScript = [==[
-- Supa Tech V2 by Merebennie (credit popup removed for OG HUB)
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer

if _G.OG_SupaStop then pcall(_G.OG_SupaStop) end

local currentCharacter = nil
local currentHumanoid = nil
local currentRootPart = nil

local lastTriggerTick = 0
local cooldownSeconds = 0.3
local toggleEnabled = true
local inCooldown = false

local function findClosestModelWithRootPart()
    if not currentRootPart then
        return nil
    end

    local closestModel = nil
    local smallestDistance = 20

    for _, descendant in pairs(workspace:GetDescendants()) do
        if descendant:IsA("Model") and descendant:FindFirstChild("HumanoidRootPart") and descendant ~= currentCharacter then
            local ok, distance = pcall(function()
                return (currentRootPart.Position - descendant.HumanoidRootPart.Position).Magnitude
            end)

            if ok and distance and distance < smallestDistance then
                closestModel = descendant
                smallestDistance = distance
            end
        end
    end

    return closestModel
end

local function sendDashAndRemoveVelocity()
    pcall(function()
        local payload = {
            {
                Dash = Enum.KeyCode.W,
                Key = Enum.KeyCode.Q,
                Goal = "KeyPress"
            }
        }
        if currentCharacter and currentCharacter:FindFirstChild("Communicate") then
            currentCharacter.Communicate:FireServer(unpack(payload))
        end
    end)

    local function findNilInstanceByNameClass(name, className)
        for _, inst in pairs(getnilinstances()) do
            if inst.ClassName == className and inst.Name == name then
                return inst
            end
        end
        return nil
    end

    pcall(function()
        local payload = {
            {
                Goal = "delete bv",
                BV = findNilInstanceByNameClass("moveme", "BodyVelocity")
            }
        }
        if currentCharacter and currentCharacter:FindFirstChild("Communicate") then
            currentCharacter.Communicate:FireServer(unpack(payload))
        end
    end)
end

local function performStickDash()
    if not currentCharacter or not currentHumanoid or not currentRootPart then
        return
    end

    local targetModel = findClosestModelWithRootPart()
    if not targetModel then
        return
    end

    local targetRoot = targetModel:FindFirstChild("HumanoidRootPart")
    if not targetRoot then
        return
    end

    local savedState = {}
    pcall(function()
        savedState.WalkSpeed = currentHumanoid.WalkSpeed
        savedState.JumpPower = currentHumanoid.JumpPower
        savedState.PlatformStand = currentHumanoid.PlatformStand
        if currentHumanoid:GetAttribute("AutoRotate") ~= nil then
            savedState.AutoRotate = currentHumanoid.AutoRotate
        else
            pcall(function()
                savedState.AutoRotate = currentHumanoid.AutoRotate
            end)
        end
    end)

    local heartbeatConnection = nil

    local function restoreCharacterState()
        if heartbeatConnection and heartbeatConnection.Disconnect then
            pcall(function()
                heartbeatConnection:Disconnect()
            end)
        end

        pcall(function()
            if currentHumanoid then
                currentHumanoid.WalkSpeed = savedState.WalkSpeed or 16
                currentHumanoid.JumpPower = savedState.JumpPower or 50
                currentHumanoid.PlatformStand = savedState.PlatformStand or false
                if savedState.AutoRotate ~= nil then
                    pcall(function()
                        currentHumanoid.AutoRotate = savedState.AutoRotate
                    end)
                end
            end

            if currentRootPart then
                currentRootPart.Velocity = Vector3.new(0, 0, 0)
                currentRootPart.RotVelocity = Vector3.new(0, 0, 0)
            end
        end)
    end

    do
        if currentHumanoid and currentRootPart and currentCharacter then
            pcall(function()
                currentHumanoid.WalkSpeed = 0
                currentHumanoid.JumpPower = 0
                currentHumanoid.PlatformStand = true
                pcall(function()
                    currentHumanoid.AutoRotate = false
                end)

                currentRootPart.Velocity = Vector3.new(0, 0, 0)
                currentRootPart.RotVelocity = Vector3.new(0, 0, 0)
            end)

            for _, d in pairs(currentCharacter:GetDescendants()) do
                local className = d.ClassName
                if className == "BodyVelocity"
                    or className == "BodyPosition"
                    or className == "BodyGyro"
                    or className == "VectorForce"
                    or className == "AlignPosition"
                    or className == "AlignOrientation"
                    or className == "LinearVelocity"
                    or className == "AngularVelocity" then
                    pcall(function()
                        d:Destroy()
                    end)
                end
            end

            heartbeatConnection = RunService.Heartbeat:Connect(function()
                if currentRootPart then
                    pcall(function()
                        currentRootPart.Velocity = Vector3.new(0, 0, 0)
                        currentRootPart.RotVelocity = Vector3.new(0, 0, 0)
                    end)
                end
                if currentHumanoid and currentHumanoid.WalkSpeed then
                    pcall(function()
                        currentHumanoid.WalkSpeed = 0
                    end)
                end
            end)
        end
    end

    pcall(sendDashAndRemoveVelocity)
    task.wait(0.2)
    pcall(function()
        if currentHumanoid then
            currentHumanoid:ChangeState(Enum.HumanoidStateType.Physics)
        end
    end)

    if currentRootPart then
        currentRootPart.CFrame = currentRootPart.CFrame * CFrame.Angles(math.rad(60), 0, 0)
    end

    local followDuration = 0.2
    local startTick = tick()
    local followConnection = nil

    followConnection = RunService.Heartbeat:Connect(function()
        if followDuration > tick() - startTick then
            local ok, targetCFrame = pcall(function()
                return CFrame.new(targetRoot.Position - targetRoot.CFrame.LookVector * 0.3) * CFrame.Angles(math.rad(60), 0, 0)
            end)
            if ok and targetCFrame and currentRootPart then
                pcall(function()
                    currentRootPart.CFrame = targetCFrame
                end)
            end
        else
            if followConnection and followConnection.Disconnect then
                pcall(function()
                    followConnection:Disconnect()
                end)
            end
        end
    end)

    repeat
        task.wait()
    until followDuration <= tick() - startTick

    pcall(function()
        if currentHumanoid then
            currentHumanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
        end
    end)

    restoreCharacterState()
end

local gui = Instance.new("ScreenGui")
gui.Name = "Merebennie_StickDashGui"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.IgnoreGuiInset = true
gui.DisplayOrder = 9999
gui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local toggleButton = Instance.new("TextButton")
toggleButton.Name = "StickDashToggle"
toggleButton.Size = UDim2.new(0, 140, 0, 25)
toggleButton.Position = UDim2.new(0.4, 0, 0.8, 0)
toggleButton.Text = "Supa Tech V2: On"
toggleButton.Font = Enum.Font.GothamBold
toggleButton.TextScaled = true
toggleButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleButton.TextStrokeTransparency = 1
toggleButton.AutoButtonColor = false
toggleButton.ZIndex = 9999
toggleButton.Visible = false -- merged into the OG HUB toggle
toggleButton.Parent = gui

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(0, 8)
toggleCorner.Parent = toggleButton

local clickSound = Instance.new("Sound")
clickSound.Name = "ButtonClickSound"
clickSound.SoundId = "rbxassetid://6042053626"
clickSound.Volume = 1
clickSound.Looped = false
clickSound.Parent = toggleButton

toggleButton.MouseButton1Click:Connect(function()
    pcall(function()
        clickSound:Play()
    end)
    toggleButton:TweenSize(UDim2.new(0, 136, 0, 23), "Out", "Quad", 0.05, true)
    task.wait(0.05)
    toggleButton:TweenSize(UDim2.new(0, 140, 0, 25), "Out", "Quad", 0.05, true)
end)

local isDragging = nil
local dragInput = nil
local dragStart = nil
local startPos = nil

toggleButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        isDragging = true
        dragStart = input.Position
        startPos = toggleButton.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                isDragging = false
            end
        end)
    end
end)

toggleButton.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and isDragging and startPos then
        local delta = input.Position - dragStart
        toggleButton.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

toggleButton.MouseButton1Click:Connect(function()
    toggleEnabled = not toggleEnabled
    if toggleEnabled then
        toggleButton.Text = "Supa Tech V2: On"
        toggleButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    else
        toggleButton.Text = "Supa Tech V2: Off"
        toggleButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    end
end)

local tweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local cooldownLabel = Instance.new("TextLabel")
cooldownLabel.Name = "CooldownLabel"
cooldownLabel.Size = UDim2.new(0, 120, 0, 30)
cooldownLabel.Position = UDim2.new(0, 10, 1, 0)
cooldownLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
cooldownLabel.BackgroundTransparency = 0.35
cooldownLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
cooldownLabel.Text = "Cooldown: 4"
cooldownLabel.Font = Enum.Font.GothamBold
cooldownLabel.TextScaled = true
cooldownLabel.TextStrokeTransparency = 1
cooldownLabel.Visible = false
cooldownLabel.ZIndex = 9999
cooldownLabel.Parent = gui

local cooldownCorner = Instance.new("UICorner")
cooldownCorner.CornerRadius = UDim.new(0, 8)
cooldownCorner.Parent = cooldownLabel

local activeConnections = {}

local function clearConnections()
    for _, conn in pairs(activeConnections) do
        if conn and conn.Disconnect then
            pcall(function()
                conn:Disconnect()
            end)
        end
    end
    activeConnections = {}
end

local function triggerDashWithCooldown()
    if not toggleEnabled or inCooldown then
        return
    end

    if cooldownSeconds <= tick() - lastTriggerTick then
        lastTriggerTick = tick()
        inCooldown = true
        task.spawn(function()
            pcall(performStickDash)
        end)

        local startPosition = UDim2.new(0, 10, 1, 0)
        local endPosition = UDim2.new(0, 10, 1, -40)
        cooldownLabel.Position = startPosition
        cooldownLabel.Visible = true
        TweenService:Create(cooldownLabel, tweenInfo, {
            Position = endPosition
        }):Play()

        task.spawn(function()
            for i = 4, 1, -1 do
                cooldownLabel.Text = "Cooldown: " .. i
                task.wait(1)
            end
            inCooldown = false
            local t = TweenService:Create(cooldownLabel, tweenInfo, {
                Position = startPosition
            })
            t:Play()
            t.Completed:Wait()
            cooldownLabel.Visible = false
        end)
    end
end

local function handleAnimationPlayed(animationTrack)
    if animationTrack then
        animationTrack = animationTrack.Animation
    end
    if animationTrack then
        local animId = tostring(animationTrack.AnimationId or "")
        if string.find(animId, "10503381238", 1, true) then
            task.delay(0.3, triggerDashWithCooldown)
            return
        end
        if string.find(animId, "13379003796", 1, true) then
            task.delay(0.3, triggerDashWithCooldown)
            return
        end
    end
end

local function onCharacterAdded(character)
    clearConnections()
    currentCharacter = character
    currentHumanoid = character:WaitForChild("Humanoid")
    currentRootPart = character:WaitForChild("HumanoidRootPart")

    local ok, conn = pcall(function()
        return currentHumanoid.AnimationPlayed:Connect(handleAnimationPlayed)
    end)
    if ok and conn then
        table.insert(activeConnections, conn)
    end

    local animator = currentHumanoid:FindFirstChildOfClass("Animator")
    if animator then
        local ok2, conn2 = pcall(function()
            return animator.AnimationPlayed:Connect(handleAnimationPlayed)
        end)
        if ok2 and conn2 then
            table.insert(activeConnections, conn2)
        end
    end
end

local charAddedConn = LocalPlayer.CharacterAdded:Connect(onCharacterAdded)
if LocalPlayer.Character then
    onCharacterAdded(LocalPlayer.Character)
end

-- OG HUB hook: turns the whole script off
_G.OG_SupaStop = function()
    toggleEnabled = false
    pcall(clearConnections)
    pcall(function() charAddedConn:Disconnect() end)
    pcall(function() gui:Destroy() end)
    _G.OG_SupaStop = nil
end

    ]==],
        LoopDash = [==[
loadstring(game:HttpGet("https://rscripts.net/raw/open-source-loopdash-script-tsb_1788200317878_Ugln5n6GM7.txt",true))()
    ]==],
    Kiba = [==[
loadstring(game:HttpGet("https://raw.githubusercontent.com/kietsonphongthanhnghia-a11y/Uhyeah/refs/heads/main/Protected_1425045629292384.lua.txt"))()
    ]==],
    SupaxTech = [==[
loadstring(game:HttpGet("https://raw.githubusercontent.com/Defy-cloud/The-Strongest-Battlegrounds/refs/heads/main/SupaxTech", true))()
    ]==],
    Techs = [==[
loadstring(game:HttpGet("https://raw.githubusercontent.com/alanbeikers9/scripts-ofuzado-actualizado/refs/heads/main/Techs_moderno.lua"))()
    ]==],
    DripzTech = [==[
loadstring(game:HttpGet("https://raw.githubusercontent.com/Defy-cloud/The-Strongest-Battlegrounds/refs/heads/main/DripzTech"))()
    ]==],
    SideDashAimbot = [==[
loadstring(game:HttpGet("https://pastefy.app/NOLMo35v/raw"))()
    ]==],
}
--// =================================================

local connections = {}
local dashAnimID = "rbxassetid://13294471966"
local activeTween = nil

--// 1. HÀM XOAY MỚI (ALIGNORIENTATION) ĐƯA LÊN ĐẦU
local function applyTwist(root, hum)
    local att = Instance.new("Attachment", root)
    local align = Instance.new("AlignOrientation", root)

    align.Mode = Enum.OrientationAlignmentMode.OneAttachment
    align.Attachment0 = att
    align.RigidityEnabled = false
    align.MaxTorque = 1000000
    align.Responsiveness = 60

    local forceOff = RunService.Heartbeat:Connect(function()
        hum.AutoRotate = false
    end)

    local function setAngle(angle)
        align.CFrame = root.CFrame * CFrame.Angles(0, math.rad(angle), 0)
    end

    -- Thực hiện xoay 4 giai đoạn
    setAngle(-Config.Angle1)
    task.wait(Config.TwistDelay)
    if align and align.Parent then setAngle(Config.Angle2) end
    task.wait(Config.TwistDelay)
    if align and align.Parent then setAngle(-Config.Angle3) end
    task.wait(Config.TwistDelay)
    if align and align.Parent then setAngle(Config.Angle4) end

    task.wait(Config.DashDuration - (Config.TwistDelay * 3))

    forceOff:Disconnect()
    align:Destroy()
    att:Destroy()
    hum.AutoRotate = true
end

--// HÀM TÌM MỤC TIÊU
local function getClosestTarget()
    local targetPos, dist = nil, Config.AimRange
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return nil end

    for _, p in pairs(Players:GetPlayers()) do
        if p ~= player and p.Character then
            local tRoot = p.Character:FindFirstChild("HumanoidRootPart")
            local tHum = p.Character:FindFirstChild("Humanoid")
            if tRoot and tHum and tHum.Health > 0 then
                local d = (root.Position - tRoot.Position).Magnitude
                if d < dist then
                    dist = d
                    local ping = Stats.Network.ServerStatsItem["Data Ping"]:GetValue() / 1000
                    local velocity = tRoot.Velocity
                    local predictionTime = math.clamp(ping, 0, 0.2)
                    targetPos = tRoot.Position + (Vector3.new(velocity.X, 0, velocity.Z) * predictionTime)
                end
            end
        end
    end
    return targetPos
end

--// NOCLIP
local noclipConnection
local function setNoclip(state)
    if state and Config.NoclipEnabled then
        if noclipConnection then noclipConnection:Disconnect() end
        noclipConnection = RunService.Stepped:Connect(function()
            local char = player.Character
            if not char or not char:FindFirstChild("HumanoidRootPart") then return end
            local root = char.HumanoidRootPart
            local params = OverlapParams.new()
            params.FilterType = Enum.RaycastFilterType.Exclude
            params.FilterDescendantsInstances = {char}
            local nearbyParts = workspace:GetPartBoundsInRadius(root.Position, Config.NoclipRange, params)
            for _, part in pairs(nearbyParts) do
                if part:FindFirstAncestorOfClass("Model") and part.Parent:FindFirstChild("Humanoid") then
                    part.CanCollide = false
                end
            end
        end)
    else
        if noclipConnection then noclipConnection:Disconnect(); noclipConnection = nil end
    end
end

local function executeDash()
    local char = player.Character
    local comms = char and char:FindFirstChild("Communicate")
    if comms then
        comms:FireServer({["Dash"] = Enum.KeyCode.W, ["Key"] = Enum.KeyCode.Q, ["Goal"] = "KeyPress"})
    end
end

--// ================= OG HUB UI (sidebar layout) =================
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")

-- remove / unload any older copy of the hub
if _G.OG_HUB_Destroy then pcall(_G.OG_HUB_Destroy) end
for _, root in ipairs({CoreGui, player:WaitForChild("PlayerGui")}) do
    pcall(function()
        local old = root:FindFirstChild("OG_HUB")
        if old then old:Destroy() end
    end)
end

local THEME = {
    BG = Color3.fromRGB(34, 34, 38),
    SIDE = Color3.fromRGB(28, 28, 32),
    ROW = Color3.fromRGB(46, 46, 52),
    LINE = Color3.fromRGB(78, 78, 86),
    ACCENT = Color3.fromRGB(236, 236, 240), -- white
    BLACK = Color3.fromRGB(8, 8, 10),
    TEXT = Color3.fromRGB(245, 245, 248),
    SUB = Color3.fromRGB(175, 175, 184),
    OFF = Color3.fromRGB(78, 78, 86),
    GREEN = Color3.fromRGB(80, 255, 120),
}

-- extra config values (saved by the Configs tab too)
Config.CamPrediction = 0.12
Config.CamMaxDist = 150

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

local orders = setmetatable({}, {__mode = "k"})
local function place(parent, inst)
    orders[parent] = (orders[parent] or 0) + 1
    inst.LayoutOrder = orders[parent]
    return inst
end

local function coreChildren()
    local out, roots = {}, {CoreGui}
    pcall(function()
        if gethui then
            local h = gethui()
            if h and h ~= CoreGui then table.insert(roots, h) end
        end
    end)
    for _, r in ipairs(roots) do
        local ok, kids = pcall(function() return r:GetChildren() end)
        if ok then
            for _, k in ipairs(kids) do table.insert(out, k) end
        end
    end
    return out
end

--// ---------- window ----------
local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(800, 450)
local W = math.min(430, vp.X - 40)
local H = math.min(262, vp.Y - 60)
local curW, curH = W, H
local SIDEBAR = 112
local TOP = 40

local sg = Instance.new("ScreenGui")
sg.Name = "OG_HUB"
sg.ResetOnSpawn = false
sg.IgnoreGuiInset = true
sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
sg.DisplayOrder = 50
if not pcall(function() sg.Parent = CoreGui end) then
    sg.Parent = player:WaitForChild("PlayerGui")
end

local main = new("Frame", {
    Name = "Main", Size = UDim2.new(0, W, 0, H),
    Position = UDim2.new(0.5, -W / 2, 0.5, -H / 2),
    BackgroundColor3 = Color3.fromRGB(38, 38, 42), BorderSizePixel = 0, ClipsDescendants = true, Visible = false,
}, sg)
corner(main, 18)
stroke(main, THEME.BLACK, 2)

--// background: anime image + gray/white tint + black corner lines (all behind the UI)
local ANIME_BG_ID = 102142071162715
local bgImage = new("ImageLabel", {
    Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Image = "rbxassetid://" .. ANIME_BG_ID,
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
        NumberSequenceKeypoint.new(0, 0.2),
        NumberSequenceKeypoint.new(0.6, 0.5),
        NumberSequenceKeypoint.new(1, 0.65),
    }),
}, tint)

-- if the id is a Decal/Model asset instead of a plain image, pull the real texture out of it
task.spawn(function()
    task.wait(3)
    if not bgImage.Parent or bgImage.IsLoaded then return end
    pcall(function()
        for _, obj in ipairs(game:GetObjects("rbxassetid://" .. ANIME_BG_ID)) do
            local list = {obj}
            for _, d in ipairs(obj:GetDescendants()) do table.insert(list, d) end
            for _, d in ipairs(list) do
                if d:IsA("Decal") or d:IsA("Texture") then bgImage.Image = d.Texture return end
                if d:IsA("ImageLabel") or d:IsA("ImageButton") then bgImage.Image = d.Image return end
            end
        end
    end)
end)

-- black L-shaped lines at the four corners
local function cornerLine(px, py, ox, oy, w, h)
    new("Frame", {
        Size = UDim2.new(0, w, 0, h), Position = UDim2.new(px, ox, py, oy), BackgroundColor3 = THEME.BLACK,
        BorderSizePixel = 0, ZIndex = 10,
    }, main)
end
local CL = 22
cornerLine(0, 0, 0, 0, CL, 3); cornerLine(0, 0, 0, 0, 3, CL)             -- top-left
cornerLine(1, 0, -CL, 0, CL, 3); cornerLine(1, 0, -3, 0, 3, CL)          -- top-right
cornerLine(0, 1, 0, -3, CL, 3); cornerLine(0, 1, 0, -CL, 3, CL)          -- bottom-left
cornerLine(1, 1, -CL, -3, CL, 3); cornerLine(1, 1, -3, -CL, 3, CL)       -- bottom-right

--// top bar: title + subtitle + version badge, window buttons on the right
local topbar = new("Frame", {Size = UDim2.new(1, 0, 0, TOP), BackgroundColor3 = THEME.BG, BackgroundTransparency = 0.35, BorderSizePixel = 0}, main)
new("TextLabel", {
    Size = UDim2.new(0, 170, 0, 18), Position = UDim2.new(0, 14, 0, 4), BackgroundTransparency = 1, Text = "OG HUB (V1.5)",
    TextColor3 = THEME.TEXT, Font = Enum.Font.GothamBold, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left,
}, topbar)
new("TextLabel", {
    Size = UDim2.new(0, 130, 0, 12), Position = UDim2.new(0, 14, 0, 22), BackgroundTransparency = 1, Text = "TSB Combat Suite",
    TextColor3 = THEME.SUB, Font = Enum.Font.Gotham, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left,
}, topbar)

local function topBtn(text, xOff)
    return new("TextButton", {
        Size = UDim2.new(0, 26, 0, 26), Position = UDim2.new(1, xOff, 0.5, -13), BackgroundTransparency = 1,
        Text = text, TextColor3 = THEME.TEXT, Font = Enum.Font.GothamBold, TextSize = 16,
    }, topbar)
end
local closeBtn = topBtn("×", -32)
local maxBtn = topBtn("□", -60)
local minBtn = topBtn("-", -88)
new("Frame", {Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), BackgroundColor3 = THEME.LINE, BorderSizePixel = 0}, topbar)

--// sidebar (search + collapsible groups)
local side = new("Frame", {
    Size = UDim2.new(0, SIDEBAR, 1, -TOP), Position = UDim2.new(0, 0, 0, TOP),
    BackgroundColor3 = THEME.SIDE, BackgroundTransparency = 0.35, BorderSizePixel = 0,
}, main)

local searchBox = new("TextBox", {
    Size = UDim2.new(1, -16, 0, 28), Position = UDim2.new(0, 8, 0, 8), BackgroundColor3 = THEME.ROW, BackgroundTransparency = 0.2, Text = "",
    PlaceholderText = "Search", TextColor3 = THEME.TEXT, PlaceholderColor3 = THEME.SUB, Font = Enum.Font.Gotham,
    TextSize = 12, ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left,
}, side)
corner(searchBox, 14)
stroke(searchBox, THEME.LINE, 1)
new("UIPadding", {PaddingLeft = UDim.new(0, 12)}, searchBox)

-- scrollable list under the search box (groups + tabs)
local sideList = new("ScrollingFrame", {
    Size = UDim2.new(1, 0, 1, -44), Position = UDim2.new(0, 0, 0, 44), BackgroundTransparency = 1, BorderSizePixel = 0,
    ScrollBarThickness = 3, ScrollBarImageColor3 = THEME.ACCENT, CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, side)
new("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, sideList)
new("UIPadding", {PaddingTop = UDim.new(0, 2), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 10), PaddingBottom = UDim.new(0, 8)}, sideList)

local content = new("Frame", {
    Size = UDim2.new(1, -SIDEBAR, 1, -TOP), Position = UDim2.new(0, SIDEBAR, 0, TOP),
    BackgroundTransparency = 1,
}, main)

new("Frame", {Size = UDim2.new(0, 1, 1, -TOP), Position = UDim2.new(0, SIDEBAR, 0, TOP), BackgroundColor3 = THEME.LINE, BackgroundTransparency = 0.4, BorderSizePixel = 0}, main)

-- toast (small popup at the bottom)
local toastLbl = new("TextLabel", {
    Size = UDim2.new(0, 200, 0, 24), Position = UDim2.new(0.5, -100 + SIDEBAR / 2, 1, -32),
    BackgroundColor3 = Color3.fromRGB(24, 24, 27), TextColor3 = THEME.TEXT, Font = Enum.Font.GothamSemibold,
    TextSize = 12, Visible = false, ZIndex = 20,
}, main)
corner(toastLbl, 12)
stroke(toastLbl, THEME.ACCENT, 1)
local toastId = 0
local function toast(msg)
    toastId = toastId + 1
    local id = toastId
    toastLbl.Text = msg
    toastLbl.Visible = true
    task.delay(1.8, function()
        if toastId == id then toastLbl.Visible = false end
    end)
end

--// ---------- pages & tabs ----------
local pages, tabButtons = {}, {}

local function newPage()
    local sf = new("ScrollingFrame", {
        Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0,
        ScrollBarThickness = 3, ScrollBarImageColor3 = THEME.ACCENT,
        CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false,
    }, content)
    new("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, sf)
    new("UIPadding", {PaddingTop = UDim.new(0, 8), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 12), PaddingBottom = UDim.new(0, 40)}, sf)
    return sf
end

-- collapsible sidebar group (like "Techs" in the reference)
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
        t.setIconColor(active and THEME.TEXT or THEME.SUB)
    end
end

-- icon: emoji/text, or "ring" = a round crosshair drawn from frames (camlock)
local function makeIcon(parent, glyph)
    if glyph == "ring" then
        local box = new("Frame", {Size = UDim2.new(0, 22, 0, 22), Position = UDim2.new(0, 10, 0.5, -11), BackgroundTransparency = 1}, parent)
        local ring = new("Frame", {Size = UDim2.new(0, 14, 0, 14), Position = UDim2.new(0, 4, 0, 4), BackgroundTransparency = 1}, box)
        corner(ring, 7)
        local ringStroke = stroke(ring, THEME.SUB, 2)
        local dot = new("Frame", {Size = UDim2.new(0, 4, 0, 4), Position = UDim2.new(0, 9, 0, 9), BackgroundColor3 = THEME.SUB, BorderSizePixel = 0}, box)
        corner(dot, 2)
        local ticks = {
            new("Frame", {Size = UDim2.new(0, 2, 0, 4), Position = UDim2.new(0, 10, 0, 0), BackgroundColor3 = THEME.SUB, BorderSizePixel = 0}, box),
            new("Frame", {Size = UDim2.new(0, 2, 0, 4), Position = UDim2.new(0, 10, 0, 18), BackgroundColor3 = THEME.SUB, BorderSizePixel = 0}, box),
            new("Frame", {Size = UDim2.new(0, 4, 0, 2), Position = UDim2.new(0, 0, 0, 10), BackgroundColor3 = THEME.SUB, BorderSizePixel = 0}, box),
            new("Frame", {Size = UDim2.new(0, 4, 0, 2), Position = UDim2.new(0, 18, 0, 10), BackgroundColor3 = THEME.SUB, BorderSizePixel = 0}, box),
        }
        return function(c)
            ringStroke.Color = c
            dot.BackgroundColor3 = c
            for _, t in ipairs(ticks) do t.BackgroundColor3 = c end
        end
    end
    local lbl = new("TextLabel", {
        Size = UDim2.new(0, 24, 1, 0), Position = UDim2.new(0, 9, 0, 0), BackgroundTransparency = 1, Text = glyph or "•",
        TextColor3 = THEME.SUB, Font = Enum.Font.GothamBold, TextSize = 15,
    }, parent)
    return function(c) lbl.TextColor3 = c end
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
    tabButtons[name] = {btn = btn, bar = bar, setIconColor = makeIcon(btn, glyph)}
    table.insert(group.btns, btn)
    btn.MouseButton1Click:Connect(function() selectTab(name) end)
    return pg
end

--// ---------- components ----------
local rowIndex = {} -- for the search box

local function section(page, text)
    local l = new("TextLabel", {
        Size = UDim2.new(1, 0, 0, 18), BackgroundTransparency = 1, Text = string.upper(text), TextColor3 = THEME.SUB,
        Font = Enum.Font.GothamSemibold, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left,
    }, page)
    place(page, l)
end

-- card with a title, optional description, and room on the right for a control (ctrlW wide)
local function row(page, text, desc, ctrlW)
    ctrlW = ctrlW or 64
    local hasDesc = desc ~= nil and desc ~= ""
    local f = new("Frame", {
        Size = UDim2.new(1, 0, 0, hasDesc and 50 or 38), BackgroundColor3 = THEME.ROW, BackgroundTransparency = 0.3, BorderSizePixel = 0,
    }, page)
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
    table.insert(rowIndex, {frame = f, text = text .. " " .. (desc or "")})
    return f
end

local uiRefresh = {}
local KNOB_ON, KNOB_OFF = Color3.fromRGB(34, 34, 38), Color3.fromRGB(215, 215, 220)

-- on/off switch. onChange(want) may return false to refuse the change
local function makeSwitch(parent, initial, onChange)
    local state = initial and true or false
    local btn = new("TextButton", {
        Size = UDim2.new(0, 40, 0, 22), Position = UDim2.new(1, -50, 0.5, -11),
        BackgroundColor3 = state and THEME.ACCENT or THEME.OFF, Text = "", AutoButtonColor = false,
    }, parent)
    corner(btn, 11)
    local knob = new("Frame", {
        Size = UDim2.new(0, 16, 0, 16), Position = state and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8),
        BackgroundColor3 = state and KNOB_ON or KNOB_OFF, BorderSizePixel = 0,
    }, btn)
    corner(knob, 8)
    local api = {button = btn}
    function api.paint(v)
        state = v and true or false
        local ti = TweenInfo.new(0.15)
        TweenService:Create(btn, ti, {BackgroundColor3 = state and THEME.ACCENT or THEME.OFF}):Play()
        TweenService:Create(knob, ti, {
            Position = state and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8),
            BackgroundColor3 = state and KNOB_ON or KNOB_OFF,
        }):Play()
    end
    function api.toggle()
        local want = not state
        if onChange and onChange(want) == false then return end
        api.paint(want)
    end
    function api.get() return state end
    btn.MouseButton1Click:Connect(api.toggle)
    return api
end

local function switchRow(page, text, initial, onChange, desc)
    local r = row(page, text, desc, 50)
    return makeSwitch(r, initial, onChange)
end

local function fmt(v) return tostring(math.floor(v * 1000 + 0.5) / 1000) end

-- slider with an editable value on the left (like the reference)
local function sliderRow(page, text, desc, get, set, min, max, step)
    local r = row(page, text, desc, 160)
    local valBox = new("TextBox", {
        Size = UDim2.new(0, 38, 0, 20), Position = UDim2.new(1, -160, 0.5, -10), BackgroundTransparency = 1,
        Text = fmt(get()), TextColor3 = THEME.SUB, Font = Enum.Font.GothamSemibold, TextSize = 11, ClearTextOnFocus = false,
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
        local v = min + a * (max - min)
        v = math.floor(v / step + 0.5) * step
        v = tonumber(string.format("%.4f", math.clamp(v, min, max)))
        set(v)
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
                if input.UserInputState == Enum.UserInputState.End then
                    sliding = false
                    page.ScrollingEnabled = true
                end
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
        if v then set(v) visual(v) end
        valBox.Text = fmt(get())
    end)
    visual(get())
    table.insert(uiRefresh, function()
        visual(get())
        valBox.Text = fmt(get())
    end)
end

local function keyRow(page, text, desc, get, set)
    local r = row(page, text, desc, 76)
    local tb = new("TextBox", {
        Size = UDim2.new(0, 64, 0, 22), Position = UDim2.new(1, -72, 0.5, -11), BackgroundColor3 = THEME.OFF,
        Text = get().Name, TextColor3 = THEME.TEXT, Font = Enum.Font.GothamSemibold, TextSize = 12, ClearTextOnFocus = false,
    }, r)
    corner(tb, 8)
    tb.FocusLost:Connect(function()
        local ok, kc = pcall(function() return Enum.KeyCode[string.upper(tb.Text)] end)
        if ok and kc then set(kc) else toast("Unknown key") end
        tb.Text = get().Name
    end)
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
        b.MouseButton1Click:Connect(item[2])
    end
end

--// ---------- script loading (run-once + toggles) ----------
local function resolveSource(src)
    local trimmed = src:match("^%s*(.-)%s*$")
    -- a bare link gets turned into a loadstring automatically
    if trimmed:match("^https?://") and not trimmed:find("%s") then
        return 'loadstring(game:HttpGet("' .. trimmed .. '"))()'
    end
    return src
end

-- Loop Dash: jump power 0, delay 0.395
local Patches = {
    LoopDash = {
        {"LethalJump%s*=%s*[%d%.]+", "LethalJump = 0"},
        {"LethalDelay%s*=%s*[%d%.]+", "LethalDelay = 0.395"},
    },
}

local function runSource(key, label)
    local src = Scripts[key]
    if not src or src:match("^%s*$") then return false, "NO SCRIPT SET" end
    src = resolveSource(src)
    -- optional text patches applied to a downloaded script before it runs
    local patches = Patches[key]
    if patches then
        local url = src:match('HttpGet%(%s*"([^"]+)"')
        if url then
            local okGet, body = pcall(function() return game:HttpGet(url, true) end)
            if okGet and type(body) == "string" then
                for _, pt in ipairs(patches) do
                    local count
                    body, count = body:gsub(pt[1], pt[2])
                    if count == 0 then
                        warn("[" .. label .. "] patch not found: " .. pt[1])
                        toast(label .. ": a setting patch was not found")
                    end
                end
                src = body
            end
        end
    end
    local fn, err = loadstring(src)
    if not fn then warn("[" .. label .. "] compile error: " .. tostring(err)) return false, "ERROR" end
    local ok, runErr = pcall(fn)
    if not ok then warn("[" .. label .. "] runtime error: " .. tostring(runErr)) return false, "ERROR" end
    return true
end

-- per-script OFF handlers
local Offs = {
    SupaScript = function()
        if _G.OG_SupaStop then _G.OG_SupaStop() end
    end,
    LoopDash = function()
        _G.SkidwareId = nil -- the script's own kill switch
        pcall(function()
            local g = CoreGui:FindFirstChild("SkidwareUI")
            if g then g:Destroy() end
        end)
    end,
}

-- things to hide right after a script loads (so it looks like it just ran, no window)
local PostLoad = {
    -- Kiba: hide its loading screen + window (any new ScreenGui for the next ~20s)
    Kiba = function(before)
        task.spawn(function()
            for _ = 1, 200 do
                for _, g in ipairs(coreChildren()) do
                    if not before[g] and g:IsA("ScreenGui") and g.Name ~= "OG_HUB" then
                        pcall(function() g.Enabled = false end)
                    end
                end
                task.wait(0.1)
            end
        end)
    end,
    LoopDash = function()
        task.spawn(function()
            for _ = 1, 40 do
                local g = CoreGui:FindFirstChild("SkidwareUI")
                local f = g and g:FindFirstChild("MainFrame")
                if f then
                    f.Visible = false
                    return
                end
                task.wait(0.1)
            end
        end)
    end,
}

local function runOnceRow(page, label, key, desc)
    local r = row(page, label, desc, 62)
    local b = new("TextButton", {
        Size = UDim2.new(0, 54, 0, 22), Position = UDim2.new(1, -62, 0.5, -11), BackgroundColor3 = THEME.ACCENT,
        Text = "Run", TextColor3 = Color3.fromRGB(30, 30, 34), Font = Enum.Font.GothamBold, TextSize = 11,
    }, r)
    corner(b, 11)
    local done = false
    b.MouseButton1Click:Connect(function()
        if done then return end
        local before = {}
        for _, g in ipairs(coreChildren()) do before[g] = true end
        local ok, msg = runSource(key, label)
        if ok then
            if PostLoad[key] then PostLoad[key](before) end
            done = true
            b.Text = "Loaded"
            b.BackgroundColor3 = THEME.OFF
            b.TextColor3 = THEME.TEXT
            toast(label .. " loaded")
        else
            toast(label .. ": " .. msg)
        end
    end)
end

local function scriptToggleRow(page, label, key, desc)
    local created = {}
    return switchRow(page, label, false, function(want)
        if want then
            local before = {}
            for _, g in ipairs(coreChildren()) do before[g] = true end
            local ok, msg = runSource(key, label)
            if not ok then toast(label .. ": " .. msg) return false end
            if PostLoad[key] then PostLoad[key](before) end
            task.delay(1.5, function()
                created = {}
                for _, g in ipairs(coreChildren()) do
                    if not before[g] and g:IsA("ScreenGui") then table.insert(created, g) end
                end
            end)
            toast(label .. " ON")
        else
            if Offs[key] then pcall(Offs[key]) end
            for _, g in ipairs(created) do pcall(function() g:Destroy() end) end
            created = {}
            toast(label .. " OFF")
        end
        return true
    end, desc)
end

--// ---------- TARGETS (players + dummies: any model with a Humanoid) ----------
local targetCache, targetAcc = {}, 1
local function refreshTargets()
    local list, seen = {}, {}
    local root = workspace:FindFirstChild("Live") or workspace
    for _, d in ipairs(root:GetDescendants()) do
        if d:IsA("Humanoid") then
            local m = d.Parent
            if m and m:IsA("Model") and m ~= player.Character and not seen[m] and m:FindFirstChild("HumanoidRootPart") then
                seen[m] = true
                table.insert(list, m)
            end
        end
    end
    -- real players are always covered, even outside the Live folder
    for _, p in ipairs(Players:GetPlayers()) do
        local m = p.Character
        if p ~= player and m and not seen[m] and m:FindFirstChildOfClass("Humanoid") and m:FindFirstChild("HumanoidRootPart") then
            seen[m] = true
            table.insert(list, m)
        end
    end
    targetCache = list
end

local function alive(m)
    if not m or not m.Parent then return false end
    local h = m:FindFirstChildOfClass("Humanoid")
    return h ~= nil and h.Health > 0 and m:FindFirstChild("HumanoidRootPart") ~= nil
end

local function nearestTarget(maxDist)
    local myRoot = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
    if not myRoot then return nil end
    local best, bestD = nil, maxDist or math.huge
    for _, m in ipairs(targetCache) do
        if alive(m) then
            local d = (myRoot.Position - m.HumanoidRootPart.Position).Magnitude
            if d < bestD then best, bestD = m, d end
        end
    end
    return best
end

track(RunService.Heartbeat:Connect(function(dt)
    targetAcc = targetAcc + dt
    if targetAcc >= 0.5 then
        targetAcc = 0
        refreshTargets()
    end
end))

--// ---------- ESP ----------
local ESP = {Enabled = false, NearestOnly = true, Highlight = true, Names = true, Distance = true, Health = true, Color = Color3.fromRGB(236, 236, 240), Rainbow = false}
local espFolder = new("Folder", {Name = "OG_ESP"}, sg)
local espObjs = {} -- [model] = {...}

local function removeESP(m)
    local o = espObjs[m]
    if o then
        pcall(function() o.hl:Destroy() end)
        pcall(function() o.bb:Destroy() end)
        espObjs[m] = nil
    end
end
local function clearESP()
    for m in pairs(espObjs) do removeESP(m) end
end

local function createESP(m)
    local hl = new("Highlight", {
        Adornee = m, FillColor = THEME.ACCENT, FillTransparency = 0.6, OutlineColor = Color3.new(1, 1, 1),
        OutlineTransparency = 0.2, DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
    }, espFolder)
    local bb = new("BillboardGui", {
        Adornee = m.HumanoidRootPart, Size = UDim2.new(0, 170, 0, 34), StudsOffset = Vector3.new(0, 3.6, 0), AlwaysOnTop = true,
    }, espFolder)
    local lbl = new("TextLabel", {
        Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, TextColor3 = Color3.new(1, 1, 1),
        TextStrokeTransparency = 0.4, Font = Enum.Font.GothamBold, TextSize = 12,
    }, bb)
    return {hl = hl, bb = bb, lbl = lbl}
end

local espAcc = 0
track(RunService.Heartbeat:Connect(function(dt)
    espAcc = espAcc + dt
    if espAcc < 0.1 then return end
    espAcc = 0
    if not ESP.Enabled then return end
    local myRoot = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
    local want = {}
    if ESP.NearestOnly then
        local n = nearestTarget()
        if n then want[n] = true end
    else
        for _, m in ipairs(targetCache) do
            if alive(m) then want[m] = true end
        end
    end
    for m in pairs(espObjs) do
        if not want[m] or not alive(m) then removeESP(m) end
    end
    for m in pairs(want) do
        local o = espObjs[m]
        if not o then
            o = createESP(m)
            espObjs[m] = o
        end
        local hum = m:FindFirstChildOfClass("Humanoid")
        o.hl.Enabled = ESP.Highlight
        local col = ESP.Rainbow and Color3.fromHSV((tick() * 0.25) % 1, 1, 1) or ESP.Color
        o.hl.FillColor = col
        o.hl.OutlineColor = col
        o.lbl.TextColor3 = col
        local lines = {}
        if ESP.Names then
            local pl = Players:GetPlayerFromCharacter(m)
            table.insert(lines, pl and pl.DisplayName or m.Name)
        end
        local info = {}
        if ESP.Distance and myRoot then table.insert(info, math.floor((myRoot.Position - m.HumanoidRootPart.Position).Magnitude) .. "m") end
        if ESP.Health and hum then table.insert(info, math.floor(hum.Health) .. " HP") end
        if #info > 0 then table.insert(lines, table.concat(info, "  ")) end
        o.lbl.Text = table.concat(lines, "\n")
        o.bb.Enabled = #lines > 0
    end
end))

--// ---------- CAMLOCK (always the nearest person / dummy) ----------
local Cam = {Enabled = false, Target = nil, Key = Enum.KeyCode.C}

track(RunService.RenderStepped:Connect(function()
    if not Cam.Enabled then return end
    local camera = workspace.CurrentCamera
    if not camera then return end
    local m = nearestTarget(Config.CamMaxDist)
    Cam.Target = m and m:FindFirstChild("HumanoidRootPart") or nil
    local t = Cam.Target
    if t then
        local aim = t.Position + t.AssemblyLinearVelocity * Config.CamPrediction
        camera.CFrame = CFrame.lookAt(camera.CFrame.Position, aim)
    end
end))

--// ---------- AUTO BLOCK (copied from the Combat GUI) ----------
do
    Config.AutoBlock = false
    Config.ABClose = 14   -- CloseRangeDistance
    Config.ABLong = 35    -- LongRangeDistance
    Config.ABM1 = false   -- M1AfterBlockEnabled
    local LocalPlayer = player
    local function ids(list) local t = {} for _, i in ipairs(list) do t[#t + 1] = "rbxassetid://" .. i end return t end
    local CloseRangeAnimations = ids({
        "16552234590", "17889290569", "17889461810", "17889458563", "17889471098", "16515448089", "16515520431", "16515503507",
        "15162694192", "15240176873", "15240216931", "15259161390", "14136436157", "14001963401", "13997092940", "14004222985",
        "13378708199", "13378751717", "13390230973", "13295936866", "13295919399", "13296577783", "13491635433", "13294471966",
        "13532604085", "13532600125", "13532562418", "10469643643", "10469630950", "10469639222", "10469493270", "10479335397",
        "17325537719", "17325522388", "17325510002", "17325513870", "13380255751", "17857788598", "17799224866", "10470104242",
        "10503381238", "18464351556", "10466974800", "10468665991", "12509505723", "18179181663", "17857880283", "12534735382",
        "12296882427", "12272894215", "15290930205", "16431491215", "16515850153", "16139402582", "13362587853", "16139108718",
        "14046756619", "134775406437626", "104895379416342", "100059874351664", "123005629431309", "98542310119798", "77509627104305", "113166426814229",
        "13376869471", "15295895753", "13370310513", "125955606488863"
    })
    local LongRangeAnimations = ids({
        "10479335397", "10468665991", "12684185971", "12509505723", "12684390285", "17275150809", "131820095363270", "13362587853",
        "14046756619", "15295895753", "15290930205", "13380255751"
    })
    local function IsPlayingAnimation(humanoid, animationList)
        for _, track in ipairs(humanoid:GetPlayingAnimationTracks()) do
            if table.find(animationList, track.Animation.AnimationId) then
                return true
            end
        end
        return false
    end
    local function StartBlock()
        LocalPlayer.Character.Communicate:FireServer({ Goal = "KeyPress", Key = Enum.KeyCode.F })
    end
    local function StopBlock()
        LocalPlayer.Character.Communicate:FireServer({ Goal = "KeyRelease", Key = Enum.KeyCode.F })
    end
    local function StartM1()
        LocalPlayer.Character.Communicate:FireServer({ Goal = "LeftClick", Mobile = true })
    end
    local function StopM1()
        LocalPlayer.Character.Communicate:FireServer({ Goal = "LeftClickRelease", Mobile = true })
    end
    local IsBlocking = false
    local IsBlockingActive = false
    Config.ABRelease = function()
        if IsBlockingActive then
            pcall(StopBlock)
            IsBlockingActive = false
        end
        IsBlocking = false
    end
    track(RunService.Heartbeat:Connect(function()
        if not Config.AutoBlock then
            if IsBlockingActive then
                pcall(StopBlock)
                IsBlockingActive = false
                IsBlocking = false
            end
            return
        end

        local allPlayers = Players:GetPlayers()
        local character = LocalPlayer.Character
        local closeRangeTarget = nil
        local closestCloseRange = math.huge
        local longRangeTarget = nil
        local closestLongRange = math.huge

        if character and character:FindFirstChild("HumanoidRootPart") and character:FindFirstChild("Communicate") then
            local myPosition = character.HumanoidRootPart.Position
            for _, p in ipairs(allPlayers) do
                if p ~= LocalPlayer then
                    local targetCharacter = p.Character
                    if targetCharacter and targetCharacter:FindFirstChild("HumanoidRootPart") and targetCharacter:FindFirstChild("Humanoid") then
                        local distance = (myPosition - targetCharacter.HumanoidRootPart.Position).Magnitude
                        if distance < Config.ABClose and distance < closestCloseRange then
                            closestCloseRange = distance
                            closeRangeTarget = p
                        end
                        if distance < Config.ABLong and distance < closestLongRange then
                            closestLongRange = distance
                            longRangeTarget = p
                        end
                    end
                end
            end
        else
            return
        end

        if longRangeTarget and IsPlayingAnimation(longRangeTarget.Character.Humanoid, LongRangeAnimations) then
            if not IsBlocking then
                IsBlocking = true
                IsBlockingActive = true
                StartBlock()
            end
        elseif closeRangeTarget and IsPlayingAnimation(closeRangeTarget.Character.Humanoid, CloseRangeAnimations) then
            if not IsBlocking then
                IsBlocking = true
                IsBlockingActive = true
                StartBlock()
            end
        elseif IsBlocking then
            IsBlocking = false
            IsBlockingActive = false
            StopBlock()
            if Config.ABM1 then
                StartM1()
                task.wait(0.11)
                StopM1()
            end
        end
    end))
end

Config.Note = function(msg)
    pcall(function() game:GetService("StarterGui"):SetCore("SendNotification", {Title = "OG HUB", Text = msg, Duration = 3}) end)
end

--// ---------- AUTO UPPERCUT -> HUNTER'S GRASP ----------
do
    Config.UHG = false
    Config.UHGDelay = 0.3     -- seconds after the uppercut starts
    Config.UHGStick = 0.35    -- seconds you stay on their head while the grasp lands
    Config.UHGHeight = 2.5    -- studs above the target's head
    Config.UHGRange = 25      -- target must be this close
    Config.UHGCdCheck = true  -- only run when Hunter's Grasp is off cooldown
    Config.UHGCooldown = 10   -- own timer (sec) used next to the on-screen cooldown check
    local lastGrasp = 0
    local UPPERCUT = {["rbxassetid://10503381238"] = true, ["rbxassetid://13379003796"] = true}
    local busy = false
    local function findGrasp()
        local function scan(c)
            if not c then return nil end
            for _, t in ipairs(c:GetChildren()) do
                if t:IsA("Tool") and string.find(string.lower(t.Name), "hunter", 1, true) then return t end
            end
        end
        return scan(player:FindFirstChild("Backpack")) or scan(player.Character)
    end
    local function guiOnCooldown(tool)
        local pg = player:FindFirstChild("PlayerGui")
        if not pg then return false end
        for _, d in ipairs(pg:GetDescendants()) do
            if d:IsA("TextLabel") and d.Text == tool.Name and d.Parent then
                for _, c in ipairs(d.Parent:GetDescendants()) do
                    if c:IsA("GuiObject") and string.find(string.lower(c.Name), "cooldown", 1, true)
                        and c.Visible and c.AbsoluteSize.X > 1 and c.AbsoluteSize.Y > 1 then
                        return true
                    end
                end
            end
        end
        return false
    end
    local function onCooldown(tool)
        local a = tool:GetAttribute("Cooldown")
        if type(a) == "number" and a > 0 then return true end
        return guiOnCooldown(tool) or (tick() - lastGrasp < Config.UHGCooldown)
    end
    local function run(root, char)
        if busy then return end
        if Config.UHGCdCheck then
            local tool0 = findGrasp()
            if tool0 and onCooldown(tool0) then return end -- Hunter's Grasp is on cooldown: skip the whole tech
        end
        busy = true
        task.wait(Config.UHGDelay)
        local t = nearestTarget(Config.UHGRange)
        local head = t and (t:FindFirstChild("Head") or t:FindFirstChild("HumanoidRootPart"))
        if head and root.Parent then
            local function stick()
                if not (head.Parent and root.Parent) then return end
                local pos = head.Position + Vector3.new(0, Config.UHGHeight, 0)
                root.CFrame = CFrame.lookAt(pos, Vector3.new(head.Position.X, pos.Y, head.Position.Z) + Vector3.new(0, 0, 0.001))
                root.AssemblyLinearVelocity = Vector3.zero
            end
            stick()
            local tool = findGrasp()
            local comm = char:FindFirstChild("Communicate")
            if tool and comm then
                local function grasp() pcall(function() comm:FireServer({Tool = tool, Goal = "Console Move"}) end) end
                lastGrasp = tick()
                grasp()
                -- stay glued to their head and fire again so the grasp connects
                local t0, fired2 = tick(), false
                while tick() - t0 < Config.UHGStick do
                    RunService.Heartbeat:Wait()
                    stick()
                    if not fired2 and tick() - t0 > 0.06 then fired2 = true grasp() end
                end
            else
                Config.Note("Hunter's Grasp not found")
            end
        end
        task.wait(0.3)
        busy = false
    end
    local function hook(char)
        local hum = char:WaitForChild("Humanoid")
        local root = char:WaitForChild("HumanoidRootPart")
        track(hum.AnimationPlayed:Connect(function(tr)
            local id = tr.Animation and tr.Animation.AnimationId
            if Config.UHG and id and UPPERCUT[id] then
                task.spawn(run, root, char)
            end
        end))
    end
    if player.Character then task.spawn(hook, player.Character) end
    track(player.CharacterAdded:Connect(function(c) task.spawn(hook, c) end))
end

--// ---------- COUNTER NOTIFIER + NO FATIGUE (from the Combat GUI) ----------
do
    Config.CNotify = false
    Config.CNRange = 20
    Config.NoFatigue = false
    local StarterGui = game:GetService("StarterGui")
    local COUNTER = {["rbxassetid://15311685628"] = Color3.fromRGB(240, 240, 240), ["rbxassetid://12351854556"] = Color3.fromRGB(0, 0, 254)}
    local highlights, cooldowns = {}, {}
    local function notify(title, text, dur)
        pcall(function() StarterGui:SetCore("SendNotification", {Title = title, Text = text, Duration = dur}) end)
    end
    local function drop(char)
        local h = highlights[char]
        if h then pcall(function() h:Destroy() end) highlights[char] = nil end
    end
    Config.CNClear = function()
        for c in pairs(highlights) do drop(c) end
    end
    local acc = 0
    track(RunService.Heartbeat:Connect(function(dt)
        local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
        if Config.NoFatigue and hum and hum.JumpPower < 50 then hum.JumpPower = 48.5 end
        if not Config.CNotify then return end
        acc = acc + dt
        if acc < 0.1 then return end
        acc = 0
        local myRoot = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
        if not myRoot then return end
        for _, p in ipairs(Players:GetPlayers()) do
            local char = p.Character
            if p ~= player and char then
                local tRoot, tHum = char:FindFirstChild("HumanoidRootPart"), char:FindFirstChildOfClass("Humanoid")
                if tRoot and tHum and (myRoot.Position - tRoot.Position).Magnitude <= Config.CNRange then
                    local color
                    for _, t in ipairs(tHum:GetPlayingAnimationTracks()) do
                        local id = t.Animation and t.Animation.AnimationId
                        if id and COUNTER[id] then color = COUNTER[id] break end
                    end
                    if color and (not cooldowns[p] or tick() - cooldowns[p] > 5) then
                        cooldowns[p] = tick()
                        if not highlights[char] then
                            highlights[char] = new("Highlight", {FillColor = color, OutlineColor = Color3.new(1, 1, 1), FillTransparency = 0.5}, char)
                        end
                        notify("Notifier", p.Name .. " used a counter move", 1.2)
                        task.delay(17.5, function()
                            drop(char)
                            notify("Notifier", p.Name .. "'s counter move cooldown has ended", 2)
                        end)
                    end
                end
            end
        end
    end))
end

--// ---------- AUTO KYOTO (Garou: Flowing Water -> side dash -> Lethal Whirlwind Stream) ----------
do
    Config.Kyoto = false
    Config.KyotoKey = Enum.KeyCode.J
    Config.KyotoDashDelay = 0.35   -- Flowing Water -> side dash
    Config.KyotoStreamDelay = 0.25 -- side dash -> Lethal Whirlwind Stream
    Config.KyotoRange = 30
    Config.KyotoRight = true       -- side dash direction
    Config.KyotoKeys = true        -- side dash with real key presses
    local running = false
    local function tool(name)
        local function scan(c)
            if not c then return nil end
            for _, t in ipairs(c:GetChildren()) do
                if t:IsA("Tool") and string.find(string.lower(t.Name), name, 1, true) then return t end
            end
        end
        return scan(player:FindFirstChild("Backpack")) or scan(player.Character)
    end
    function Config.RunKyoto(auto)
        if running then return end
        local char = player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local comm = char and char:FindFirstChild("Communicate")
        local fw, lws = tool("flowing water"), tool("lethal whirlwind")
        if not (root and comm) then Config.Note("Kyoto: no character/Communicate") return end
        if not (lws and (fw or auto)) then Config.Note("Kyoto: missing " .. (fw and "" or "Flowing Water ") .. (lws and "" or "Lethal Whirlwind Stream") .. " (are you Garou?)") return end
        local target = nearestTarget(Config.KyotoRange)
        local tRoot = target and target:FindFirstChild("HumanoidRootPart")
        if not tRoot then Config.Note("No target in range") return end
        running = true
        if not auto then Config.Note("Kyoto: go") end
        local function face()
            if tRoot.Parent and root.Parent then
                root.CFrame = CFrame.lookAt(root.Position, Vector3.new(tRoot.Position.X, root.Position.Y, tRoot.Position.Z))
            end
        end
        task.spawn(function()
            if not auto then
                face()
                pcall(function() comm:FireServer({Tool = fw, Goal = "Console Move"}) end)
            end
            task.wait(Config.KyotoDashDelay)
            -- side dash: real key presses (A or D held + Q), remote call as the fallback
            local sideKey = Config.KyotoRight and Enum.KeyCode.D or Enum.KeyCode.A
            local VIM
            pcall(function() VIM = game:GetService("VirtualInputManager") end)
            local usedKeys = false
            if VIM and Config.KyotoKeys then
                usedKeys = pcall(function()
                    VIM:SendKeyEvent(true, sideKey, false, game)
                    task.wait(0.05)
                    VIM:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
                    task.wait(0.05)
                    VIM:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
                    task.wait(0.15)
                    VIM:SendKeyEvent(false, sideKey, false, game)
                end)
            end
            if not usedKeys then
                pcall(function()
                    comm:FireServer({Dash = sideKey, Key = Enum.KeyCode.Q, Goal = "KeyPress"})
                end)
            end
            task.wait(Config.KyotoStreamDelay)
            face()
            for _ = 1, 3 do
                pcall(function() comm:FireServer({Tool = lws, Goal = "Console Move"}) end)
                task.wait(0.08)
            end
            task.wait(0.4)
            running = false
        end)
    end
    -- AUTO: when YOU use Flowing Water, the rest of the combo runs by itself
    _G.OG_KyotoAuto = function()
        if Config.Kyoto then task.defer(Config.RunKyoto, true) end
    end
    if hookmetamethod and getnamecallmethod and not _G.OG_KyotoHooked then
        _G.OG_KyotoHooked = true
        local oldNamecall
        local function handler(self, ...)
            if getnamecallmethod() == "FireServer" and typeof(self) == "Instance" and self.Name == "Communicate"
                and not (checkcaller and checkcaller()) then
                local data = ...
                if type(data) == "table" and data.Goal == "Console Move" and typeof(data.Tool) == "Instance"
                    and string.find(string.lower(data.Tool.Name), "flowing water", 1, true) then
                    local cb = _G.OG_KyotoAuto
                    if cb then cb() end
                end
            end
            return oldNamecall(self, ...)
        end
        oldNamecall = hookmetamethod(game, "__namecall", newcclosure and newcclosure(handler) or handler)
    elseif not hookmetamethod then
        Config.Note("Auto Kyoto: executor has no hookmetamethod, use the Kyoto key instead")
    end
    track(UIS.InputBegan:Connect(function(i, gpe)
        if gpe or not Config.Kyoto then return end
        if i.KeyCode == Config.KyotoKey then Config.RunKyoto() end
    end))
end

--// ---------- AUTO FARM (teleports to a target and spams every move) ----------
do
    Config.AutoFarm = false
    Config.AFAlive = true
    Config.AFMode = 1          -- 1 = closest, 2 = lowest HP, 3 = random
    Config.AFDist = 3          -- studs behind the target
    Config.AFMoves = true      -- auto use every move
    Config.AFM1 = true         -- M1 while every move is on cooldown
    Config.AFMoveDelay = 0.12  -- seconds between move rounds
    Config.AFRandomTime = 4    -- random mode: seconds before picking someone new
    Config.AFDummies = false   -- also farm dummies / NPCs
    local cur, curT, pickT = nil, 0, 0

    local function candidates()
        local list = {}
        for _, m in ipairs(targetCache) do
            if alive(m) and (Config.AFDummies or Players:GetPlayerFromCharacter(m)) then
                table.insert(list, m)
            end
        end
        return list
    end

    local function pick(myRoot)
        local list = candidates()
        if #list == 0 then return nil end
        if Config.AFMode == 1 then
            local best, bd = nil, math.huge
            for _, m in ipairs(list) do
                local d = (m.HumanoidRootPart.Position - myRoot.Position).Magnitude
                if d < bd then best, bd = m, d end
            end
            return best
        elseif Config.AFMode == 2 then
            local best, bh = nil, math.huge
            for _, m in ipairs(list) do
                local h = m:FindFirstChildOfClass("Humanoid").Health
                if h < bh then best, bh = m, h end
            end
            return best
        end
        -- random: keep the same one for a while, then roll again
        if cur and alive(cur) and table.find(list, cur) and tick() - curT < Config.AFRandomTime then return cur end
        curT = tick()
        return list[math.random(1, #list)]
    end

    track(RunService.Heartbeat:Connect(function()
        if not Config.AutoFarm then cur = nil return end
        if Config.AFHoldCollect or Config.AFHoldFish then return end
        local char = player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not root or not hum or hum.Health <= 0 then return end
        if tick() - pickT > 0.2 or not alive(cur) then
            pickT = tick()
            cur = pick(root)
        end
        if cur and alive(cur) then
            local tr = cur.HumanoidRootPart
            local pos = (tr.CFrame * CFrame.new(0, 0, Config.AFDist)).Position
            root.CFrame = CFrame.lookAt(pos, Vector3.new(tr.Position.X, pos.Y, tr.Position.Z))
            root.AssemblyLinearVelocity = Vector3.zero
        end
    end))

    local function guiOnCooldown(tool)
        local pg = player:FindFirstChild("PlayerGui")
        if not pg then return false end
        for _, d in ipairs(pg:GetDescendants()) do
            if d:IsA("TextLabel") and d.Text == tool.Name and d.Parent then
                for _, c in ipairs(d.Parent:GetDescendants()) do
                    if c:IsA("GuiObject") and string.find(string.lower(c.Name), "cooldown", 1, true)
                        and c.Visible and c.AbsoluteSize.X > 1 and c.AbsoluteSize.Y > 1 then
                        return true
                    end
                end
            end
        end
        return false
    end
    local function toolOnCooldown(tool)
        local a = tool:GetAttribute("Cooldown")
        if type(a) == "number" and a > 0 then return true end
        return guiOnCooldown(tool)
    end

    task.spawn(function()
        while Config.AFAlive do
            task.wait(math.max(Config.AFMoveDelay, 0.03))
            if Config.AutoFarm and not (Config.AFHoldCollect or Config.AFHoldFish) and cur and alive(cur) then
                local char = player.Character
                local comm = char and char:FindFirstChild("Communicate")
                if comm then
                    local firedMove = false
                    if Config.AFMoves then
                        local tools = {}
                        for _, holder in ipairs({player:FindFirstChild("Backpack"), char}) do
                            if holder then
                                for _, t in ipairs(holder:GetChildren()) do
                                    if t:IsA("Tool") then table.insert(tools, t) end
                                end
                            end
                        end
                        for _, t in ipairs(tools) do
                            if not (Config.AutoFarm and alive(cur)) then break end
                            if not toolOnCooldown(t) then
                                firedMove = true
                                pcall(function() comm:FireServer({Tool = t, Goal = "Console Move"}) end)
                                task.wait(0.03)
                            end
                        end
                    end
                    -- every move on cooldown (or moves off): fall back to M1
                    if Config.AFM1 and not firedMove then
                        pcall(function() comm:FireServer({Goal = "LeftClick", Mobile = true}) end)
                        task.wait(0.05)
                        pcall(function() comm:FireServer({Goal = "LeftClickRelease", Mobile = true}) end)
                    end
                end
            end
        end
    end)
end

--// ---------- TROLL (fly / noclip / walkspeed / invisible) ----------
do
    Config.Fly = false
    Config.FlySpeed = 60
    Config.TNoclip = false
    Config.WS = false
    Config.WSValue = 50
    Config.Invis = false
    local bv, bg
    local wasWS, wasInvis = false, false
    local decalOrig = {}

    local function stopFly()
        if bv then pcall(function() bv:Destroy() end) bv = nil end
        if bg then pcall(function() bg:Destroy() end) bg = nil end
        local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
        if hum then pcall(function() hum.PlatformStand = false end) end
    end

    local function setInvis(on)
        local char = player.Character
        if not char then return end
        for _, d in ipairs(char:GetDescendants()) do
            if d:IsA("BasePart") then
                d.LocalTransparencyModifier = on and 1 or 0
            elseif d:IsA("Decal") then
                if on then
                    if decalOrig[d] == nil then decalOrig[d] = d.Transparency end
                    d.Transparency = 1
                elseif decalOrig[d] ~= nil then
                    d.Transparency = decalOrig[d]
                    decalOrig[d] = nil
                end
            end
        end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            pcall(function() hum.DisplayDistanceType = on and Enum.HumanoidDisplayDistanceType.None or Enum.HumanoidDisplayDistanceType.Viewer end)
        end
    end

    track(RunService.Heartbeat:Connect(function()
        local char = player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not root or not hum then return end

        -- fly
        if Config.Fly and hum.Health > 0 then
            local cam = workspace.CurrentCamera
            if not bv or bv.Parent ~= root then
                stopFly()
                bv = Instance.new("BodyVelocity")
                bv.MaxForce = Vector3.new(1e9, 1e9, 1e9)
                bv.Velocity = Vector3.zero
                bv.Parent = root
                bg = Instance.new("BodyGyro")
                bg.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
                bg.P = 9e4
                bg.Parent = root
            end
            hum.PlatformStand = true
            local look, right = cam.CFrame.LookVector, cam.CFrame.RightVector
            local flatLook = Vector3.new(look.X, 0, look.Z)
            local flatRight = Vector3.new(right.X, 0, right.Z)
            flatLook = flatLook.Magnitude > 0 and flatLook.Unit or Vector3.zero
            flatRight = flatRight.Magnitude > 0 and flatRight.Unit or Vector3.zero
            local md = hum.MoveDirection
            local fwd, side = md:Dot(flatLook), md:Dot(flatRight)
            local vel = look * fwd + right * side
            if UIS:IsKeyDown(Enum.KeyCode.Space) or hum.Jump then vel = vel + Vector3.new(0, 1, 0) end
            if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then vel = vel - Vector3.new(0, 1, 0) end
            bv.Velocity = vel * Config.FlySpeed
            bg.CFrame = cam.CFrame
        elseif bv then
            stopFly()
        end

        -- walkspeed
        if Config.WS then
            hum.WalkSpeed = Config.WSValue
            wasWS = true
        elseif wasWS then
            hum.WalkSpeed = 16
            wasWS = false
        end

        -- invisible (only you see this, it is client side)
        if Config.Invis then
            setInvis(true)
            wasInvis = true
        elseif wasInvis then
            setInvis(false)
            wasInvis = false
        end
    end))

    track(RunService.Stepped:Connect(function()
        if not Config.TNoclip and not Config.Fly then return end
        local char = player.Character
        if not char then return end
        for _, p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") and p.CanCollide then p.CanCollide = false end
        end
    end))

    Config.TrollCleanup = function()
        if Config.FlingCleanup then Config.FlingCleanup() end
        Config.Fly, Config.TNoclip, Config.WS, Config.Invis = false, false, false, false
        stopFly()
        pcall(function()
            local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = 16 end
        end)
        pcall(setInvis, false)
    end
end

--// ---------- FLING (target fling + fling all) ----------
do
    Config.FlingOn = false       -- keeps flinging the chosen player
    Config.FlingAll = false      -- loops through everyone
    Config.FlingName = ""        -- chosen player (name or display name, partial is fine)
    Config.FlingTime = 1.2       -- seconds spent on each player in Fling All
    Config.FlingAlive = true
    local session = nil          -- {origin = CFrame, bav = BodyAngularVelocity}

    local function myParts()
        local char = player.Character
        return char, char and char:FindFirstChild("HumanoidRootPart"), char and char:FindFirstChildOfClass("Humanoid")
    end

    local function findPlayer(txt)
        txt = string.lower(txt or "")
        if txt == "" then return nil end
        local partial
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= player then
                local n, d = string.lower(p.Name), string.lower(p.DisplayName)
                if n == txt or d == txt then return p end
                if not partial and (string.find(n, txt, 1, true) or string.find(d, txt, 1, true)) then partial = p end
            end
        end
        return partial
    end
    Config.FlingFind = findPlayer

    local function startSession()
        if session then return true end
        local char, root = myParts()
        if not root then return false end
        local bav = Instance.new("BodyAngularVelocity")
        bav.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
        bav.AngularVelocity = Vector3.new(0, 1e5, 0)
        bav.P = 1e9
        bav.Parent = root
        session = {origin = root.CFrame, bav = bav}
        return true
    end

    local function endSession()
        if not session then return end
        local s = session
        session = nil
        pcall(function() s.bav:Destroy() end)
        local char, root, hum = myParts()
        if root then
            root.AssemblyLinearVelocity = Vector3.zero
            root.AssemblyAngularVelocity = Vector3.zero
            root.CFrame = s.origin
            task.wait()
            root.AssemblyLinearVelocity = Vector3.zero
            root.AssemblyAngularVelocity = Vector3.zero
        end
        if hum then pcall(function() hum:ChangeState(Enum.HumanoidStateType.GettingUp) end) end
    end

    -- sit on one player for `dur` seconds (stops early if the toggle that started it is switched off)
    local function flingOne(p, dur, stillWanted)
        local t0 = tick()
        while tick() - t0 < dur and Config.FlingAlive and stillWanted() do
            local tc = p.Character
            local tr = tc and tc:FindFirstChild("HumanoidRootPart")
            local th = tc and tc:FindFirstChildOfClass("Humanoid")
            local char, root = myParts()
            if not (tr and th and th.Health > 0 and root) then return end
            if not startSession() then return end
            root.CFrame = CFrame.new(tr.Position + tr.AssemblyLinearVelocity * 0.1)
            root.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            -- never stay below the map
            if root.Position.Y < -200 then root.CFrame = session.origin end
            RunService.Heartbeat:Wait()
        end
    end

    track(RunService.Stepped:Connect(function()
        if not session then return end
        local char = player.Character
        if not char then return end
        for _, p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") and p.CanCollide then p.CanCollide = false end
        end
    end))

    task.spawn(function()
        while Config.FlingAlive do
            if Config.FlingAll then
                for _, p in ipairs(Players:GetPlayers()) do
                    if not (Config.FlingAlive and Config.FlingAll) then break end
                    if p ~= player then
                        flingOne(p, Config.FlingTime, function() return Config.FlingAll end)
                    end
                end
                task.wait()
            elseif Config.FlingOn then
                local p = findPlayer(Config.FlingName)
                if p then
                    flingOne(p, 0.5, function() return Config.FlingOn and not Config.FlingAll end)
                else
                    endSession()
                    task.wait(0.5)
                end
            else
                endSession()
                task.wait(0.2)
            end
        end
        endSession()
    end)

    Config.FlingCleanup = function()
        Config.FlingOn, Config.FlingAll, Config.FlingAlive = false, false, false
        endSession()
    end
end

--// ---------- AUTO FISH COOKIES (open source TSB auto fisher, telemetry line removed) ----------
do
    Config.AutoFish = false
    Config.FishStealth = "Underground" -- "Off", "Shore" or "Underground"
    Config.AFHoldFish = false          -- Auto Farm stands still while fishing
    local FISH_SRC = [==[
--!strict
-- TSB Auto Fisher Bot
-- Automatically hooks on nibble and plays the fishing reel minigame when you start fishing.
-- Re-running this script cleanly replaces the previous instance.

if type(_G.__TSBAutoFisherCleanup) == "function" then
	pcall(_G.__TSBAutoFisherCleanup)
end

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local FishingFolder = ReplicatedStorage:WaitForChild("Fishing")
local Animations = require(FishingFolder:WaitForChild("Animations"))
local Cast = require(FishingFolder:WaitForChild("Cast"))
local Client = require(FishingFolder:WaitForChild("Client"))
local ConfigModule = require(FishingFolder:WaitForChild("Config"))
local Minigame = require(FishingFolder:WaitForChild("FishingMinigame"))

local CONFIG = {
	Enabled = true,
	AutoHook = true,
	HookDelay = 0.01, -- seconds to wait after nibble starts before hooking
	AutoReel = true,
	Lookahead = 0.13, -- seconds of velocity prediction for the reel bar
	Deadzone = 0.006,
	AutoApproach = false, -- automatically move to nearest valid shore spot when away from water
	MoveMode = "Smart", -- "Smart" (walk if <= 35 studs, else teleport), "Teleport", or "Walk"
	WalkThreshold = 35,
	AutoRecast = true, -- automatically trigger FishingPrompt (E) when idle near water
	RecastDelay = 0.85,
	FastMode = true, -- reduces AutoCast/CastDelay/ReelLock and uses 4.00s min-wait seed
	FastSeed = 3912, -- Config.biteWait(3912, 0) == 4.0009s (minimum possible in 4..12s)
	StealthMode = "Underground", -- "Off", "Shore" (safest shore), or "Underground" (hidden under shore/ice)
	AntiThreat = true, -- automatically relocate to safest spot if another player gets close
	ThreatRadius = 20,
	AntiKnockback = true, -- lock position against skill knockback/pulls & strip foreign velocity movers
	AutoOpenPresent = true, -- automatically open caught presents via ChristmasShop.Fx
	Debug = false,
}

local function log(...)
	if CONFIG.Debug then
		print("[TSB-AutoFish]", ...)
	end
end

local state = {
	connections = {} :: { RBXScriptConnection },
	activeMinigame = nil :: any,
	nibbleHookedFor = nil :: any,
	nibbleAt = 0,
	lastPromptFire = 0,
	lastMoveAt = 0,
	lastOpenPresentAt = 0,
	idleSince = 0,
	lastM1RecoveryAt = 0,
	cachedShoreSpots = nil :: { { pos: Vector3, water: Vector3 } }?,
	prevHook = nil :: number?,
	prevFish = nil :: number?,
	hookVel = 0,
	fishVel = 0,
	originalPlay = nil :: ((any) -> boolean?)?,
	originalCast = nil :: ((...any) -> ...any)?,
	originalStumble = nil :: ((...any) -> ...any)?,
	originalNamecall = nil :: ((...any) -> ...any)?,
	origConfig = nil :: { AutoCast: number, CastDelay: number, ReelLock: number, ArcHeight: { number } }?,
	holdingPrompt = false,
	stealthPlatform = nil :: Part?,
	cachedUndergroundSpots = nil :: { { pos: Vector3, water: Vector3 } }?,
	anchorSpot = nil :: { pos: Vector3, water: Vector3 }?,
}

local function setPressed(pressed: boolean)
	if Minigame.Pressed ~= pressed then
		Minigame.Pressed = pressed
	end
end

local function resetTracker()
	state.prevHook = nil
	state.prevFish = nil
	state.hookVel = 0
	state.fishVel = 0
	setPressed(false)
end

-- FastMode: tune client timings & force minimum 4.00s biteWait seed
local FishingRemote = FishingFolder:WaitForChild("FishingRemote")
state.origConfig = {
	AutoCast = ConfigModule.AutoCast,
	CastDelay = ConfigModule.CastDelay,
	ReelLock = ConfigModule.Minigame and ConfigModule.Minigame.ReelLock or 0.75,
	ArcHeight = ConfigModule.ArcHeight,
}
if CONFIG.FastMode then
	ConfigModule.AutoCast = 0.05
	ConfigModule.CastDelay = 0.05
	if ConfigModule.Minigame then
		ConfigModule.Minigame.ReelLock = 0.05
	end
end

local origCast = Cast.cast
state.originalCast = origCast
Cast.cast = function(key: any, target: any, seed: any, ...)
	if CONFIG.Enabled and CONFIG.FastMode and key == LocalPlayer then
		seed = CONFIG.FastSeed
	end
	local res = origCast(key, target, seed, ...)
	-- In Underground mode, drop bobber vertically onto the verified water target so it never collides
	-- with the roof/bank/ice chunks during client-side stepFly, while preserving exact flight timing.
	if CONFIG.Enabled and key == LocalPlayer and CONFIG.StealthMode == "Underground" then
		local st = Cast.state(LocalPlayer)
		if st and typeof(st.target) == "Vector3" then
			local dropStart = st.target + Vector3.new(0, 2, 0)
			st.from = dropStart
			st.pos = dropStart
			st.arc = 0
		end
	end
	return res
end

-- Prevent catch/fail stumble pushback from knocking the character off the stealth spot
local origStumble = Animations.stumble
state.originalStumble = origStumble
Animations.stumble = function(...)
	if CONFIG.Enabled and CONFIG.StealthMode ~= "Off" then
		return
	end
	return origStumble(...)
end

if type(hookmetamethod) == "function" then
	local oldNc
	oldNc = hookmetamethod(game, "__namecall", function(self: any, ...)
		local method = getnamecallmethod and getnamecallmethod() or ""
		if CONFIG.Enabled and CONFIG.FastMode and self == FishingRemote and method == "FireServer" then
			local args = { ... }
			if args[1] == "cast" and type(args[3]) == "number" then
				args[3] = CONFIG.FastSeed
				return oldNc(self, table.unpack(args))
			end
		end
		return oldNc(self, ...)
	end)
	state.originalNamecall = oldNc
end

-- Hook Minigame.Play so we always get the exact local minigame instance (ignoring other players' mirrored GUIs)
local origPlay = Minigame.Play
state.originalPlay = origPlay
Minigame.Play = function(self: any, ...)
	state.activeMinigame = self
	resetTracker()
	log("Minigame started, HookSize =", self.Config and self.Config.HookSize, "Difficulty =", self.Config and self.Config.Difficulty)
	local ok, res = pcall(origPlay, self, ...)
	if state.activeMinigame == self then
		state.activeMinigame = nil
		resetTracker()
	end
	if not ok then
		error(res)
	end
	return res
end

local function findFallbackMinigameGui(): (GuiObject?, GuiObject?)
	for _, gui in ipairs(PlayerGui:GetChildren()) do
		if gui.Name == "FishingMinigame" and (gui:IsA("ScreenGui") or (gui:IsA("SurfaceGui") and gui.AlwaysOnTop)) then
			if gui.Enabled then
				local root = gui:FindFirstChild("Root")
				local bar = root and root:FindFirstChild("Bar")
				local track = bar and bar:FindFirstChild("Track")
				local hook = track and track:FindFirstChild("Hook")
				local fish = track and track:FindFirstChild("Fish")
				if hook and hook:IsA("GuiObject") and fish and fish:IsA("GuiObject") then
					return hook, fish
				end
			end
		end
	end
	return nil, nil
end

local function stepReel(dt: number)
	local hookObj: GuiObject? = nil
	local fishObj: GuiObject? = nil

	if state.activeMinigame then
		local mg = state.activeMinigame
		if not mg.Gui or not mg.Gui.Enabled then
			return
		end
		hookObj = mg.Hook
		fishObj = mg.Fish
	else
		hookObj, fishObj = findFallbackMinigameGui()
	end

	if not hookObj or not fishObj then
		return
	end

	-- In FishingMinigame:
	-- Hook has AnchorPoint (0, 1), Position = UDim2.fromScale(0, 1 - hookBottom), Size = UDim2.fromScale(1, hookSize)
	-- Fish has AnchorPoint (0.5, 0.5), Position = UDim2.fromScale(0.5, 1 - fishCenter)
	local hookSize = hookObj.Size.Y.Scale
	local hookBottom = 1 - hookObj.Position.Y.Scale
	local hookCenter = hookBottom + hookSize * 0.5
	local fishCenter = 1 - fishObj.Position.Y.Scale

	local safeDt = math.max(dt, 1 / 240)
	if state.prevHook ~= nil and state.prevFish ~= nil then
		local rawHookVel = (hookCenter - state.prevHook) / safeDt
		local rawFishVel = (fishCenter - state.prevFish) / safeDt
		local alpha = 1 - math.exp(-18 * safeDt)
		state.hookVel += (rawHookVel - state.hookVel) * alpha
		state.fishVel += (rawFishVel - state.fishVel) * alpha
	end
	state.prevHook = hookCenter
	state.prevFish = fishCenter

	local predictedFish = math.clamp(fishCenter + state.fishVel * CONFIG.Lookahead, 0.04, 0.96)
	local predictedHook = hookCenter + state.hookVel * CONFIG.Lookahead
	local err = predictedFish - predictedHook

	-- Edge clamping: avoid hugging extremes when fish is near boundaries
	if hookBottom <= 0.005 and fishCenter > hookCenter then
		setPressed(true)
	elseif (hookBottom + hookSize) >= 0.995 and fishCenter < hookCenter then
		setPressed(false)
	elseif err > CONFIG.Deadzone then
		setPressed(true)
	elseif err < -CONFIG.Deadzone then
		setPressed(false)
	end
end

local function collectShoreSpots(): { { pos: Vector3, water: Vector3 } }
	if state.cachedShoreSpots and #state.cachedShoreSpots > 0 then
		return state.cachedShoreSpots
	end
	local spots = {}
	local map = workspace:FindFirstChild("Map")
	local waterPart = CollectionService:GetTagged(ConfigModule.WaterTag or "FishingWater")[1]
	if not map or not waterPart or not waterPart:IsA("BasePart") then
		return spots
	end

	local rp = RaycastParams.new()
	rp.FilterType = Enum.RaycastFilterType.Include
	rp.FilterDescendantsInstances = { map }
	rp.RespectCanCollide = true

	local halfX, halfZ = waterPart.Size.X / 2, waterPart.Size.Z / 2
	for i = 0, 23 do
		local angle = (i / 24) * math.tau
		local dir = Vector3.new(math.cos(angle), 0, math.sin(angle))
		local edgeOffset = Vector3.new(dir.X * (halfX + 5), 10, dir.Z * (halfZ + 5))
		local probe = (waterPart.CFrame * CFrame.new(edgeOffset)).Position
		local hit = workspace:Raycast(probe, Vector3.new(0, -30, 0), rp)
		if hit and not hit.Instance:HasTag(ConfigModule.WaterTag or "FishingWater") then
			local standPos = hit.Position + Vector3.new(0, 3, 0)
			local near = ConfigModule.waterNear(standPos)
			if near and not ConfigModule.inLake(standPos) then
				table.insert(spots, { pos = standPos, water = near })
			end
		end
	end

	state.cachedShoreSpots = spots
	return spots
end

local function collectUndergroundSpots(): { { pos: Vector3, water: Vector3 } }
	if state.cachedUndergroundSpots and #state.cachedUndergroundSpots > 0 then
		return state.cachedUndergroundSpots
	end
	local spots = {}
	local map = workspace:FindFirstChild("Map")
	local waterPart = CollectionService:GetTagged(ConfigModule.WaterTag or "FishingWater")[1]
	if not map or not waterPart or not waterPart:IsA("BasePart") then
		return spots
	end
	local rp = RaycastParams.new()
	rp.FilterType = Enum.RaycastFilterType.Include
	rp.FilterDescendantsInstances = { map }
	rp.RespectCanCollide = true

	local op = OverlapParams.new()
	op.FilterType = Enum.RaycastFilterType.Include
	op.FilterDescendantsInstances = { map }

	local waterTopY = waterPart.Position.Y + waterPart.Size.Y * 0.5
	local standY = waterTopY - 3.6 -- ~431.9 (head ~434.4, well under 438+ opaque snow bank)
	local halfX, halfZ = waterPart.Size.X * 0.5, waterPart.Size.Z * 0.5
	for i = 0, 35 do
		local angle = (i / 36) * math.tau
		local dir = Vector3.new(math.cos(angle), 0, math.sin(angle))
		for _, extra in ipairs({ 3, 5, 8 }) do
			local edgeOffset = Vector3.new(dir.X * (halfX + extra), 0, dir.Z * (halfZ + extra))
			local worldEdge = (waterPart.CFrame * CFrame.new(edgeOffset)).Position
			local standPos = Vector3.new(worldEdge.X, standY, worldEdge.Z)
			local hit = workspace:Raycast(Vector3.new(standPos.X, waterTopY + 25, standPos.Z), Vector3.new(0, -35, 0), rp)
			if hit and not hit.Instance:HasTag(ConfigModule.WaterTag or "FishingWater") and hit.Instance.Transparency < 0.2 and hit.Position.Y > standPos.Y + 3.5 then
				local overlap = workspace:GetPartBoundsInBox(CFrame.new(standPos), Vector3.new(2, 4.5, 2), op)
				if #overlap == 0 then
					local near = ConfigModule.waterNear(standPos)
					if near and not ConfigModule.inLake(standPos) then
						local dirToWater = (Vector3.new(near.X, standPos.Y, near.Z) - standPos) * Vector3.new(1, 0, 1)
						if dirToWater.Magnitude > 0.01 then
							local unit = dirToWater.Unit
							local hasWaterTarget = false
							for _, d in ipairs({ 12, 18, 24, 30 }) do
								local aimHit = workspace:Raycast((standPos + unit * d) + Vector3.new(0, 6, 0), Vector3.new(0, -40, 0), rp)
								if aimHit and aimHit.Instance:HasTag(ConfigModule.WaterTag or "FishingWater") then
									hasWaterTarget = true
									break
								end
							end
							if hasWaterTarget then
								table.insert(spots, { pos = standPos, water = near })
								break
							end
						end
					end
				end
			end
		end
	end
	state.cachedUndergroundSpots = spots
	return spots
end

local function ensureStealthPlatform(standPos: Vector3)
	if not state.stealthPlatform or not state.stealthPlatform.Parent then
		local p = Instance.new("Part")
		p.Name = "TSBStealthPlatform"
		p.Anchored = true
		p.CanCollide = true
		p.Transparency = 1
		p.Size = Vector3.new(16, 4, 16)
		p.Parent = workspace
		state.stealthPlatform = p
	end
	-- Top surface at standPos.Y - 3.0 (4 studs thick so character cannot tunnel)
	(state.stealthPlatform :: Part).CFrame = CFrame.new(standPos.X, standPos.Y - 5.0, standPos.Z)
end

local function nearestThreatDist(pos: Vector3): number
	local minD = math.huge
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and plr.Character then
			local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
			if hrp and hrp:IsA("BasePart") then
				local d = ((hrp.Position - pos) * Vector3.new(1, 0, 1)).Magnitude
				if d < minD then
					minD = d
				end
			end
		end
	end
	return minD
end

local function pickSafestSpot(spots: { { pos: Vector3, water: Vector3 } }, fallbackPos: Vector3): { pos: Vector3, water: Vector3 }?
	local bestSpot: { pos: Vector3, water: Vector3 }? = nil
	local bestScore = -math.huge
	for _, spot in ipairs(spots) do
		local threat = nearestThreatDist(spot.pos)
		local score = if threat == math.huge then -(spot.pos - fallbackPos).Magnitude else threat
		if score > bestScore then
			bestScore = score
			bestSpot = spot
		end
	end
	return bestSpot
end

local function hasOpaqueRoof(pos: Vector3): boolean
	local map = workspace:FindFirstChild("Map")
	if not map then
		return true
	end
	local rp = RaycastParams.new()
	rp.FilterType = Enum.RaycastFilterType.Include
	rp.FilterDescendantsInstances = { map }
	rp.RespectCanCollide = true
	local hit = workspace:Raycast(Vector3.new(pos.X, pos.Y + 25, pos.Z), Vector3.new(0, -25, 0), rp)
	return hit ~= nil
		and not hit.Instance:HasTag(ConfigModule.WaterTag or "FishingWater")
		and hit.Instance.Transparency < 0.2
		and hit.Position.Y > pos.Y + 3.5
end

local function stepAutoApproach(): boolean
	local stealthActive = CONFIG.StealthMode == "Underground" or CONFIG.StealthMode == "Shore"
	if not CONFIG.AutoApproach and not stealthActive then
		return false
	end
	local character = LocalPlayer.Character
	local hrp = character and character:FindFirstChild("HumanoidRootPart")
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if not hrp or not hrp:IsA("BasePart") or not humanoid or humanoid.Health <= 0 then
		return true
	end
	if character:FindFirstChild("HoldingPresent") or character:FindFirstChild("Ragdoll") then
		return true
	end

	local near = ConfigModule.waterNear(hrp.Position)
	local inLake = ConfigModule.inLake(hrp.Position)
	local threatNearby = CONFIG.AntiThreat and nearestThreatDist(hrp.Position) < CONFIG.ThreatRadius

	if CONFIG.StealthMode == "Underground" then
		local waterPart = CollectionService:GetTagged(ConfigModule.WaterTag or "FishingWater")[1]
		local waterTopY = if waterPart and waterPart:IsA("BasePart") then (waterPart.Position.Y + waterPart.Size.Y * 0.5) else 435.5
		local fixedY = waterTopY - 3.6
		local anchored = state.anchorSpot ~= nil
			and ((hrp.Position - state.anchorSpot.pos) * Vector3.new(1, 0, 1)).Magnitude <= 1.5
		if anchored and near and not inLake and hasOpaqueRoof(hrp.Position) and math.abs(hrp.Position.Y - fixedY) <= 1.5 and not threatNearby then
			ensureStealthPlatform(Vector3.new(hrp.Position.X, fixedY, hrp.Position.Z))
			return false
		end
	elseif near and not inLake and not threatNearby then
		return false
	end

	local now = os.clock()
	if now - state.lastMoveAt < 0.8 then
		return true
	end
	state.lastMoveAt = now

	local spots = if CONFIG.StealthMode == "Underground" then collectUndergroundSpots() else collectShoreSpots()
	local bestSpot = if (stealthActive or threatNearby)
		then pickSafestSpot(spots, hrp.Position)
		else nil

	if not bestSpot then
		local bestDist = math.huge
		for _, spot in ipairs(spots) do
			local d = (spot.pos - hrp.Position).Magnitude
			if d < bestDist then
				bestDist = d
				bestSpot = spot
			end
		end
	end
	if not bestSpot then
		return true
	end

	local dist = (bestSpot.pos - hrp.Position).Magnitude
	local useWalk = CONFIG.StealthMode ~= "Underground" and (CONFIG.MoveMode == "Walk" or (CONFIG.MoveMode == "Smart" and dist <= CONFIG.WalkThreshold))

	if useWalk then
		humanoid:MoveTo(bestSpot.pos)
		log("AutoApproach: walking to shore, dist =", math.floor(dist))
	else
		if CONFIG.StealthMode == "Underground" then
			state.anchorSpot = bestSpot
			ensureStealthPlatform(bestSpot.pos)
		end
		local lookTarget = Vector3.new(bestSpot.water.X, bestSpot.pos.Y, bestSpot.water.Z)
		hrp.CFrame = CFrame.lookAt(bestSpot.pos, lookTarget)
		hrp.AssemblyLinearVelocity = Vector3.zero
		log("Stealth/Approach: moved to spot, mode =", CONFIG.StealthMode)
	end

	return true
end

local function stepAutoRecast()
	if not CONFIG.AutoRecast or state.holdingPrompt then
		return
	end
	if Cast.state(LocalPlayer) ~= nil then
		return
	end
	local now = os.clock()
	if now - state.lastPromptFire < CONFIG.RecastDelay then
		return
	end
	local prompt = CollectionService:GetTagged(ConfigModule.PromptTag or "FishingPrompt")[1]
	if prompt and prompt:IsA("ProximityPrompt") and prompt.Enabled then
		state.lastPromptFire = now
		if type(fireproximityprompt) == "function" then
			pcall(fireproximityprompt, prompt)
			log("AutoRecast: fireproximityprompt")
		end
		-- Fallback: if fireproximityprompt didn't start a cast within 0.75s, use InputHoldBegin/End
		task.delay(0.75, function()
			if not CONFIG.Enabled or not CONFIG.AutoRecast then
				return
			end
			if Cast.state(LocalPlayer) ~= nil then
				return
			end
			if prompt.Parent and prompt.Enabled and not state.holdingPrompt then
				state.holdingPrompt = true
				pcall(function()
					prompt:InputHoldBegin()
					task.wait((prompt.HoldDuration or 0.375) + 0.05)
					prompt:InputHoldEnd()
				end)
				state.holdingPrompt = false
				log("AutoRecast: InputHold fallback")
			end
		end)
	end
end

local function stepAutoOpenPresent()
	if not CONFIG.AutoOpenPresent then
		return
	end
	local character = LocalPlayer.Character
	if not character then
		return
	end
	if not character:FindFirstChild("HoldingPresent") and not character:FindFirstChild("ShopPresent") then
		return
	end
	local now = os.clock()
	if now - state.lastOpenPresentAt < 0.8 then
		return
	end
	local christmasShop = ReplicatedStorage:FindFirstChild("ChristmasShop")
	local fx = christmasShop and christmasShop:FindFirstChild("Fx")
	if fx and fx:IsA("RemoteEvent") then
		state.lastOpenPresentAt = now
		fx:FireServer("Open")
		log("AutoOpenPresent: fired Fx('Open')")
	end
end

local function stepAntiSkill(): boolean
	local character = LocalPlayer.Character
	local hrp = character and character:FindFirstChild("HumanoidRootPart")
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if not hrp or not hrp:IsA("BasePart") or not humanoid or humanoid.Health <= 0 then
		return false
	end

	-- 1. Strip any skill knockback/pull movers & zero velocity
	if CONFIG.AntiKnockback and CONFIG.StealthMode == "Underground" then
		for _, child in ipairs(hrp:GetChildren()) do
			if child:IsA("BodyMover") or child:IsA("LinearVelocity") or child:IsA("VectorForce") or child:IsA("AlignPosition") then
				child:Destroy()
			end
		end
		if hrp.AssemblyLinearVelocity.Magnitude > 2 then
			hrp.AssemblyLinearVelocity = Vector3.zero
		end
		if hrp.AssemblyAngularVelocity.Magnitude > 1 then
			hrp.AssemblyAngularVelocity = Vector3.zero
		end
	end

	-- 2. Live threat evasion (works even mid-cast!)
	if CONFIG.AntiThreat and CONFIG.StealthMode == "Underground" and state.anchorSpot then
		local distToThreat = nearestThreatDist(state.anchorSpot.pos)
		if distToThreat < CONFIG.ThreatRadius then
			if Cast.state(LocalPlayer) ~= nil then
				pcall(Client.cancel)
			end
			local spots = collectUndergroundSpots()
			local safeSpot: { pos: Vector3, water: Vector3 }? = nil
			local bestDist = -math.huge
			for _, spot in ipairs(spots) do
				local d = nearestThreatDist(spot.pos)
				if d >= CONFIG.ThreatRadius and d > bestDist then
					bestDist = d
					safeSpot = spot
				end
			end
			if safeSpot then
				state.anchorSpot = safeSpot
				ensureStealthPlatform(safeSpot.pos)
				local lookTarget = Vector3.new(safeSpot.water.X, safeSpot.pos.Y, safeSpot.water.Z)
				hrp.CFrame = CFrame.lookAt(safeSpot.pos, lookTarget)
				hrp.AssemblyLinearVelocity = Vector3.zero
				log("AntiThreat: relocated to safe spot, threat dist =", math.floor(bestDist))
				return false
			else
				-- All spots compromised: hide deep underground until area clears
				local evadePos = state.anchorSpot.pos + Vector3.new(0, -120, 0)
				ensureStealthPlatform(evadePos)
				hrp.CFrame = CFrame.new(evadePos) * hrp.CFrame.Rotation
				hrp.AssemblyLinearVelocity = Vector3.zero
				return true
			end
		end
	end

	-- 3. Hard anchor lock against pulls/knockbacks
	if CONFIG.AntiKnockback and CONFIG.StealthMode == "Underground" and state.anchorSpot then
		if (hrp.Position - state.anchorSpot.pos).Magnitude > 0.35 then
			ensureStealthPlatform(state.anchorSpot.pos)
			hrp.CFrame = CFrame.new(state.anchorSpot.pos) * hrp.CFrame.Rotation
			hrp.AssemblyLinearVelocity = Vector3.zero
		end
	end

	return false
end

local function doSingleM1()
	local character = LocalPlayer.Character
	local comm = character and character:FindFirstChild("Communicate")
	if comm and comm:IsA("RemoteEvent") then
		comm:FireServer({ Goal = "LeftClick" })
		task.delay(0.08, function()
			if comm.Parent then
				comm:FireServer({ Goal = "LeftClickRelease" })
			end
		end)
		log("Recovery: fired 1x M1 via Communicate")
	elseif type(mouse1click) == "function" then
		pcall(mouse1click)
		log("Recovery: fired 1x mouse1click")
	end
end

local hbConn = RunService.RenderStepped:Connect(function(dt: number)
	if not CONFIG.Enabled then
		resetTracker()
		return
	end

	stepAutoOpenPresent()
	if stepAntiSkill() then
		state.idleSince = 0
		return
	end

	local castState = Cast.state(LocalPlayer)
	if not castState then
		state.nibbleHookedFor = nil
		if state.prevHook ~= nil then
			resetTracker()
		end
		local character = LocalPlayer.Character
		local holdingPresent = character and (character:FindFirstChild("HoldingPresent") or character:FindFirstChild("ShopPresent"))
		if holdingPresent then
			state.idleSince = 0
		else
			local now = os.clock()
			if state.idleSince == 0 then
				state.idleSince = now
			elseif now - state.idleSince >= 4.5 and now - state.lastM1RecoveryAt >= 6 then
				state.lastM1RecoveryAt = now
				state.idleSince = now
				doSingleM1()
			end
		end
		if not stepAutoApproach() then
			stepAutoRecast()
		end
		return
	end

	state.idleSince = 0

	local phase = castState.phase

	if phase == "nibble" then
		if state.nibbleHookedFor ~= castState then
			state.nibbleHookedFor = castState
			state.nibbleAt = os.clock()
			log("Nibble detected!")
		elseif CONFIG.AutoHook and (os.clock() - state.nibbleAt) >= CONFIG.HookDelay then
			if castState.phase == "nibble" then
				log("Auto-hooking fish")
				Client.click(true)
				task.defer(Client.click, false)
			end
		end
	elseif phase == "bite" then
		state.nibbleHookedFor = nil
		if CONFIG.AutoReel then
			stepReel(dt)
		end
	else
		state.nibbleHookedFor = nil
		if state.prevHook ~= nil then
			resetTracker()
		end
	end
end)
table.insert(state.connections, hbConn)

local function cleanup()
	for _, conn in ipairs(state.connections) do
		conn:Disconnect()
	end
	table.clear(state.connections)
	if state.originalPlay and Minigame.Play ~= state.originalPlay then
		Minigame.Play = state.originalPlay
	end
	if state.originalCast and Cast.cast ~= state.originalCast then
		Cast.cast = state.originalCast
	end
	if state.originalStumble and Animations.stumble ~= state.originalStumble then
		Animations.stumble = state.originalStumble
	end
	if state.originalNamecall and type(hookmetamethod) == "function" then
		pcall(hookmetamethod, game, "__namecall", state.originalNamecall)
	end
	if state.origConfig then
		ConfigModule.AutoCast = state.origConfig.AutoCast
		ConfigModule.CastDelay = state.origConfig.CastDelay
		ConfigModule.ArcHeight = state.origConfig.ArcHeight
		if ConfigModule.Minigame then
			ConfigModule.Minigame.ReelLock = state.origConfig.ReelLock
		end
	end
	if state.stealthPlatform then
		state.stealthPlatform:Destroy()
		state.stealthPlatform = nil
	end
	resetTracker()
	_G.TSBAutoFish = nil
	log("Cleaned up")
end

_G.__TSBAutoFisherCleanup = cleanup
_G.TSBAutoFish = {
	Config = CONFIG,
	Stop = cleanup,
	Toggle = function(val: boolean?)
		if val == nil then
			CONFIG.Enabled = not CONFIG.Enabled
		else
			CONFIG.Enabled = val
		end
		if not CONFIG.Enabled then
			resetTracker()
		end
		print("[TSB-AutoFish] Enabled =", CONFIG.Enabled)
		return CONFIG.Enabled
	end,
	SetAFK = function(val: boolean?)
		local on = if val == nil then not (CONFIG.AutoApproach and CONFIG.AutoRecast) else val
		CONFIG.AutoApproach = on
		CONFIG.AutoRecast = on
		if on then
			CONFIG.Enabled = true
		end
		print("[TSB-AutoFish] AFK Mode =", on)
		return on
	end,
	SetStealth = function(mode: string)
		CONFIG.StealthMode = mode
		if mode == "Off" and state.stealthPlatform then
			state.stealthPlatform:Destroy()
			state.stealthPlatform = nil
		end
		print("[TSB-AutoFish] StealthMode =", mode)
		return mode
	end,
}

print("[TSB-AutoFish] Loaded! StealthMode=" .. CONFIG.StealthMode .. " | AutoRecast + FastMode ON.")
]==]

    local function stopFish()
        pcall(function()
            if _G.TSBAutoFish and _G.TSBAutoFish.Stop then _G.TSBAutoFish.Stop() end
        end)
        if _G.__TSBAutoFisherCleanup then pcall(_G.__TSBAutoFisherCleanup) end
        Config.AFHoldFish = false
    end

    local function startFish()
        local rs = game:GetService("ReplicatedStorage")
        if not rs:FindFirstChild("Fishing") then
            toast("Fishing isn't available in this server right now")
            return false
        end
        local code = string.gsub(FISH_SRC, 'StealthMode = "Underground"', 'StealthMode = "' .. Config.FishStealth .. '"', 1)
        local fn, err = loadstring(code)
        if not fn then
            toast("Auto Fish failed to load")
            warn("[OG HUB] auto fish compile error: " .. tostring(err))
            return false
        end
        Config.AFHoldFish = true
        task.spawn(function()
            local ok, e = pcall(fn)
            if not ok then warn("[OG HUB] auto fish error: " .. tostring(e)) end
        end)
        return true
    end

    function Config.SetFish(v)
        if v then
            if not startFish() then return false end
        else
            stopFish()
        end
        Config.AutoFish = v
    end
    function Config.RestartFish()
        if Config.AutoFish then stopFish() startFish() end
    end
    Config.FishCleanup = function()
        Config.AutoFish = false
        stopFish()
    end
end

--// ---------- AUTO COLLECT COOKIES (pauses Auto Farm while it grabs the drops) ----------
do
    Config.AutoCookie = false
    Config.CookieName = "cookie"   -- part of the drop's name (not case sensitive)
    Config.CookieAlive = true
    Config.AFHoldCollect = false
    local drops = {}               -- [instance] = true
    local skipped = {}             -- drops that could not be collected

    local function isDrop(i)
        if not (i:IsA("BasePart") or i:IsA("Model")) then return false end
        local pat = string.lower(Config.CookieName or "")
        if pat == "" or not string.find(string.lower(i.Name), pat, 1, true) then return false end
        -- ignore anything that belongs to a character
        local m = i:FindFirstAncestorOfClass("Model")
        if m and m:FindFirstChildOfClass("Humanoid") then return false end
        if i:IsA("Model") and i:FindFirstChildOfClass("Humanoid") then return false end
        return true
    end

    local function addDrop(i)
        if drops[i] or skipped[i] or not isDrop(i) then return end
        drops[i] = true
        i.AncestryChanged:Connect(function(_, parent)
            if not parent then drops[i] = nil end
        end)
    end

    function Config.CookieScan()
        drops = {}
        skipped = {}
        for _, d in ipairs(workspace:GetDescendants()) do addDrop(d) end
        local n = 0
        for _ in pairs(drops) do n = n + 1 end
        return n
    end

    track(workspace.DescendantAdded:Connect(function(d)
        if Config.AutoCookie then addDrop(d) end
    end))

    local function posOf(i)
        if i:IsA("Model") then
            local ok, cf = pcall(function() return i:GetPivot() end)
            return ok and cf.Position or nil
        end
        return i.Position
    end

    local function nearestDrop(root)
        local best, bd
        for i in pairs(drops) do
            if i.Parent then
                local p = posOf(i)
                if p then
                    local d = (p - root.Position).Magnitude
                    if not bd or d < bd then best, bd = i, d end
                end
            end
        end
        return best
    end

    task.spawn(function()
        while Config.CookieAlive do
            task.wait(0.15)
            if not Config.AutoCookie then
                Config.AFHoldCollect = false
            else
                local char = player.Character
                local root = char and char:FindFirstChild("HumanoidRootPart")
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                local d = (root and hum and hum.Health > 0) and nearestDrop(root) or nil
                if d then
                    Config.AFHoldCollect = true
                    local t0 = tick()
                    while Config.CookieAlive and Config.AutoCookie and d.Parent and tick() - t0 < 2 do
                        local p = posOf(d)
                        if not (p and root.Parent) then break end
                        root.CFrame = CFrame.new(p + Vector3.new(0, 2, 0))
                        root.AssemblyLinearVelocity = Vector3.zero
                        for _, x in ipairs(d:IsA("Model") and d:GetDescendants() or {d}) do
                            if x:IsA("BasePart") and firetouchinterest then
                                pcall(function()
                                    firetouchinterest(root, x, 0)
                                    firetouchinterest(root, x, 1)
                                end)
                            elseif x:IsA("ProximityPrompt") and fireproximityprompt then
                                pcall(fireproximityprompt, x)
                            end
                        end
                        for _, x in ipairs(d:GetChildren()) do
                            if x:IsA("ProximityPrompt") and fireproximityprompt then pcall(fireproximityprompt, x) end
                        end
                        RunService.Heartbeat:Wait()
                    end
                    if d.Parent then skipped[d] = true drops[d] = nil end -- could not be picked up, do not retry forever
                else
                    Config.AFHoldCollect = false -- nothing left to grab: Auto Farm continues
                end
            end
        end
        Config.AFHoldCollect = false
    end)

    Config.CookieCleanup = function()
        Config.AutoCookie, Config.CookieAlive, Config.AFHoldCollect = false, false, false
    end
end

--// ---------- build pages ----------
local grpMain = sideGroup("Main")
local combatPage = addTab("Combat", grpMain, "⚔️")
local abPage = addTab("Auto Block", grpMain, "🛡️")
local utilPage = addTab("Utility", grpMain, "🧰")
local configPage = addTab("Configs", grpMain, "📁")
local grpExtras = sideGroup("Extras")
local espPage = addTab("ESP", grpExtras, "👁️")
local camPage = addTab("Camlock", grpExtras, "ring")
local settingsPage = addTab("Settings", grpExtras, "⚙️")
local grpFarm = sideGroup("Farm")
local farmPage = addTab("Auto Farm", grpFarm, "🤖")
local grpTroll = sideGroup("Troll")
local trollPage = addTab("Troll", grpTroll, "😈")

-- TROLL
section(trollPage, "Movement")
switchRow(trollPage, "Fly", Config.Fly, function(v) Config.Fly = v end, "move with WASD, Space up, Ctrl down (jump button on mobile)")
sliderRow(trollPage, "Fly Speed", "studs per second", function() return Config.FlySpeed end, function(v) Config.FlySpeed = v end, 10, 250, 1)
switchRow(trollPage, "Noclip", Config.TNoclip, function(v) Config.TNoclip = v end, "walk through walls")
switchRow(trollPage, "WalkSpeed", Config.WS, function(v) Config.WS = v end, "uses the speed below")
sliderRow(trollPage, "WalkSpeed Value", "default is 16", function() return Config.WSValue end, function(v) Config.WSValue = v end, 16, 200, 1)
section(trollPage, "Visual")
switchRow(trollPage, "Invisible", Config.Invis, function(v) Config.Invis = v end, "hides your character (only on your screen)")

section(trollPage, "Fling")
do
    local r = row(trollPage, "Target Player", "type a name (partial is fine)", 150)
    local box = new("TextBox", {
        Size = UDim2.new(0, 140, 0, 24), Position = UDim2.new(1, -148, 0.5, -12), BackgroundColor3 = THEME.OFF,
        Text = Config.FlingName, PlaceholderText = "player name", PlaceholderColor3 = THEME.SUB, TextColor3 = THEME.TEXT,
        Font = Enum.Font.GothamSemibold, TextSize = 11, ClearTextOnFocus = false,
    }, r)
    corner(box, 8)
    local function setName(n) Config.FlingName = n box.Text = n end
    box.FocusLost:Connect(function()
        local p = Config.FlingFind(box.Text)
        if p then setName(p.Name) elseif box.Text ~= "" then toast("No player found") end
    end)
    buttonRow(trollPage, {
        {"Pick Closest", function()
            local _, myRoot = player.Character, player.Character and player.Character:FindFirstChild("HumanoidRootPart")
            if not myRoot then return end
            local best, bd = nil, math.huge
            for _, p in ipairs(Players:GetPlayers()) do
                local tr = p ~= player and p.Character and p.Character:FindFirstChild("HumanoidRootPart")
                if tr then
                    local d = (tr.Position - myRoot.Position).Magnitude
                    if d < bd then best, bd = p, d end
                end
            end
            if best then setName(best.Name) else toast("Nobody nearby") end
        end},
        {"Clear", function() setName("") end},
    })
end
switchRow(trollPage, "Fling Target", Config.FlingOn, function(v)
    if v and not Config.FlingFind(Config.FlingName) then toast("Pick a target first") return false end
    Config.FlingOn = v
end, "keeps flinging the chosen player")
switchRow(trollPage, "Fling All", Config.FlingAll, function(v) Config.FlingAll = v end, "goes through everyone, one after another")
sliderRow(trollPage, "Time Per Player", "Fling All: seconds on each player", function() return Config.FlingTime end, function(v) Config.FlingTime = v end, 0.3, 3, 0.1)

-- AUTO FARM
section(farmPage, "Auto Farm")
switchRow(farmPage, "Auto Farm", Config.AutoFarm, function(v)
    Config.AutoFarm = v
end, "teleports you to a target and uses your moves nonstop")
do
    local modes = {"Closest", "Lowest HP", "Random"}
    local r = row(farmPage, "Target Mode", "who to farm", 196)
    local btns = {}
    local function paintModes()
        for i, b in ipairs(btns) do
            local on = (Config.AFMode == i)
            b.BackgroundColor3 = on and THEME.ACCENT or THEME.OFF
            b.TextColor3 = on and KNOB_ON or THEME.TEXT
        end
    end
    for i, name in ipairs(modes) do
        local b = new("TextButton", {
            Size = UDim2.new(0, 62, 0, 24), Position = UDim2.new(1, -204 + (i - 1) * 66, 0.5, -12),
            BackgroundColor3 = THEME.OFF, Text = name, TextColor3 = THEME.TEXT, Font = Enum.Font.GothamBold,
            TextSize = 10, AutoButtonColor = false,
        }, r)
        corner(b, 8)
        b.MouseButton1Click:Connect(function() Config.AFMode = i paintModes() end)
        btns[i] = b
    end
    paintModes()
end
section(farmPage, "Cookies")
switchRow(farmPage, "Auto Collect Cookies", Config.AutoCookie, function(v)
    if v then toast("Cookies: " .. Config.CookieScan() .. " drops found") end
    Config.AutoCookie = v
end, "teleports to cookie drops, then Auto Farm continues")
do
    local r = row(farmPage, "Cookie Name", "part of the drop's name", 150)
    local box = new("TextBox", {
        Size = UDim2.new(0, 140, 0, 24), Position = UDim2.new(1, -148, 0.5, -12), BackgroundColor3 = THEME.OFF,
        Text = Config.CookieName, TextColor3 = THEME.TEXT, Font = Enum.Font.GothamSemibold, TextSize = 11, ClearTextOnFocus = false,
    }, r)
    corner(box, 8)
    box.FocusLost:Connect(function()
        if box.Text ~= "" then Config.CookieName = box.Text else box.Text = Config.CookieName end
    end)
    buttonRow(farmPage, {{"Scan For Cookies", function() toast("Found " .. Config.CookieScan() .. " drops") end}})
end
switchRow(farmPage, "Auto Fish Cookies", Config.AutoFish, function(v)
    return Config.SetFish(v)
end, "auto casts, hooks and reels. Auto Farm waits while it runs")
do
    local r = row(farmPage, "Fish Hiding Spot", "where you stand while fishing", 196)
    local names = {"Off", "Shore", "Underground"}
    local btns = {}
    local function paint()
        for i, b in ipairs(btns) do
            local on = (Config.FishStealth == names[i])
            b.BackgroundColor3 = on and THEME.ACCENT or THEME.OFF
            b.TextColor3 = on and KNOB_ON or THEME.TEXT
        end
    end
    for i, n in ipairs(names) do
        local b = new("TextButton", {
            Size = UDim2.new(0, 62, 0, 24), Position = UDim2.new(1, -204 + (i - 1) * 66, 0.5, -12),
            BackgroundColor3 = THEME.OFF, Text = n, TextColor3 = THEME.TEXT, Font = Enum.Font.GothamBold,
            TextSize = 10, AutoButtonColor = false,
        }, r)
        corner(b, 8)
        b.MouseButton1Click:Connect(function()
            Config.FishStealth = n
            paint()
            Config.RestartFish()
        end)
        btns[i] = b
    end
    paint()
end

switchRow(farmPage, "Auto Use Moves", Config.AFMoves, function(v) Config.AFMoves = v end, "fires every move (1-4) while farming")
switchRow(farmPage, "Auto M1", Config.AFM1, function(v) Config.AFM1 = v end, "M1s automatically while your moves are on cooldown")
switchRow(farmPage, "Include Dummies", Config.AFDummies, function(v) Config.AFDummies = v end, "off = real players only")
section(farmPage, "Settings")
sliderRow(farmPage, "Distance", "studs behind the target", function() return Config.AFDist end, function(v) Config.AFDist = v end, 0, 12, 0.5)
sliderRow(farmPage, "Move Speed", "delay between move rounds (sec), lower = faster", function() return Config.AFMoveDelay end, function(v) Config.AFMoveDelay = v end, 0.03, 1, 0.01)
sliderRow(farmPage, "Random Switch Time", "random mode: sec before picking someone new", function() return Config.AFRandomTime end, function(v) Config.AFRandomTime = v end, 1, 15, 0.5)

-- COMBAT
section(combatPage, "Dash")
switchRow(combatPage, "Instant Twisted Dash", Config.Enabled, function(v) Config.Enabled = v end,
    "Auto-aims and twists when you dash")
section(combatPage, "Auto Kyoto")
switchRow(combatPage, "Auto Kyoto", Config.Kyoto, function(v) Config.Kyoto = v end,
    "use Flowing Water and it side dashes + fires Lethal Whirlwind Stream for you")
keyRow(combatPage, "Kyoto Key", "manual: runs the whole combo yourself", function() return Config.KyotoKey end, function(k) Config.KyotoKey = k end)
buttonRow(combatPage, {{"Run Kyoto now", function() Config.RunKyoto() end}})
switchRow(combatPage, "Side Dash Right", Config.KyotoRight, function(v) Config.KyotoRight = v end, "off = dash left")
switchRow(combatPage, "Dash With Keys", Config.KyotoKeys, function(v) Config.KyotoKeys = v end, "presses A/D + Q for real. Off = remote dash")
sliderRow(combatPage, "Dash Delay", "Flowing Water to side dash (sec)", function() return Config.KyotoDashDelay end, function(v) Config.KyotoDashDelay = v end, 0.05, 1, 0.01)
sliderRow(combatPage, "Stream Delay", "side dash to Lethal Whirlwind Stream (sec)", function() return Config.KyotoStreamDelay end, function(v) Config.KyotoStreamDelay = v end, 0.05, 1, 0.01)
section(combatPage, "Uppercut Tech")
switchRow(combatPage, "Uppercut Hunter's Grasp", Config.UHG, function(v) Config.UHG = v end,
    "after your uppercut: tp onto their head, then Hunter's Grasp")
sliderRow(combatPage, "Grasp Delay", "wait after the uppercut starts (sec), lower = faster", function() return Config.UHGDelay end, function(v) Config.UHGDelay = v end, 0.05, 1, 0.005)
switchRow(combatPage, "Only Off Cooldown", Config.UHGCdCheck, function(v) Config.UHGCdCheck = v end, "skips the tech while Hunter's Grasp is on cooldown")
sliderRow(combatPage, "Grasp Cooldown", "backup timer between uses (sec)", function() return Config.UHGCooldown end, function(v) Config.UHGCooldown = v end, 2, 30, 0.5)
sliderRow(combatPage, "Stick Time", "how long you stay on their head (sec)", function() return Config.UHGStick end, function(v) Config.UHGStick = v end, 0.1, 1, 0.05)
sliderRow(combatPage, "Head Height", "how far above their head you land (studs)", function() return Config.UHGHeight end, function(v) Config.UHGHeight = v end, 0, 8, 0.5)
section(combatPage, "Techs")
runOnceRow(combatPage, "No CD Dash", "NoCDDash", "Dash with no cooldown (adds its own small toggle)")
runOnceRow(combatPage, "Combat GUI", "CombatGUI", "Auto block, counter notifier and more")
scriptToggleRow(combatPage, "Supa Script", "SupaScript", "Supa Tech V2, runs with no window")
scriptToggleRow(combatPage, "Loop Dash Script", "LoopDash", "Lethal loop dash, jump 0 and delay 0.395")
runOnceRow(combatPage, "Kiba", "Kiba", "Kiba tech, loads hidden")
runOnceRow(combatPage, "Supax Tech", "SupaxTech", "Supax tech")
runOnceRow(combatPage, "K1ng/Lethal Tech", "Techs", "Auto King tech and auto lethal (opens its own menu)")
runOnceRow(combatPage, "Dripz Tech", "DripzTech", "Dripz tech")
runOnceRow(combatPage, "Side Dash Aimbot", "SideDashAimbot", "Aims your side dash at the target")

-- CONFIGS
local savedKeys = {"Delay", "TweenBackDist", "TweenSpeed", "DashDuration", "Angle1", "Angle2", "Angle3", "Angle4", "TwistDelay", "AimRange", "NoclipRange", "NoclipEnabled", "CamPrediction", "CamMaxDist", "ABClose", "ABLong", "UHGDelay", "UHGStick", "UHGHeight", "UHGCooldown", "CNRange", "KyotoDashDelay", "KyotoStreamDelay"}
local defaults = {}
for _, k in ipairs(savedKeys) do defaults[k] = Config[k] end
local CONFIG_FILE = "OG_HUB_config.json"

local function refreshUI()
    for _, f in ipairs(uiRefresh) do pcall(f) end
end

section(configPage, "Config manager")
buttonRow(configPage, {
    {"Save", function()
        if not writefile then toast("Executor can't save files") return end
        local data = {}
        for _, k in ipairs(savedKeys) do data[k] = Config[k] end
        local ok = pcall(function() writefile(CONFIG_FILE, HttpService:JSONEncode(data)) end)
        toast(ok and "Config saved" or "Save failed")
    end},
    {"Load", function()
        if not (readfile and isfile) then toast("Executor can't read files") return end
        if not isfile(CONFIG_FILE) then toast("No saved config yet") return end
        local ok, data = pcall(function() return HttpService:JSONDecode(readfile(CONFIG_FILE)) end)
        if not ok or type(data) ~= "table" then toast("Config file is broken") return end
        for _, k in ipairs(savedKeys) do
            if data[k] ~= nil and type(data[k]) == type(defaults[k]) then Config[k] = data[k] end
        end
        refreshUI()
        toast("Config loaded")
    end},
    {"Reset", function()
        for _, k in ipairs(savedKeys) do Config[k] = defaults[k] end
        refreshUI()
        toast("Defaults restored")
    end},
})
local function cfgSlider(label, desc, key, min, max, step)
    sliderRow(configPage, label, desc, function() return Config[key] end, function(v) Config[key] = v end, min, max, step)
end
section(configPage, "Dash")
cfgSlider("Delay Dash", "wait before the dash fires", "Delay", 0, 1, 0.01)
cfgSlider("Back Dist", "how far you slide back first", "TweenBackDist", 0, 20, 0.5)
cfgSlider("Tween Speed", "how long the slide back takes", "TweenSpeed", 0.1, 3, 0.05)
cfgSlider("Dash Duration", "how long the twist lasts", "DashDuration", 0.2, 2, 0.05)
cfgSlider("Aim Range", "how close a target must be", "AimRange", 1, 50, 1)
section(configPage, "Twist angles")
cfgSlider("R1 Angle", "first turn", "Angle1", 0, 360, 1)
cfgSlider("L1 Angle", "second turn", "Angle2", 0, 360, 1)
cfgSlider("R2 Angle", "third turn", "Angle3", 0, 360, 1)
cfgSlider("L2 Angle", "last turn", "Angle4", 0, 360, 1)
cfgSlider("Twist Speed", "time between turns", "TwistDelay", 0.01, 0.3, 0.01)
section(configPage, "Noclip")
local noclipSwitch = switchRow(configPage, "Noclip on dash", Config.NoclipEnabled, function(v) Config.NoclipEnabled = v end,
    "walk through players while dashing")
table.insert(uiRefresh, function() noclipSwitch.paint(Config.NoclipEnabled) end)
cfgSlider("Noclip Range", "how far around you it applies", "NoclipRange", 1, 30, 1)

-- ESP
section(espPage, "Player ESP")
switchRow(espPage, "ESP", false, function(v)
    ESP.Enabled = v
    if not v then clearESP() end
end, "shows players and dummies through walls")
switchRow(espPage, "Nearest only", ESP.NearestOnly, function(v) ESP.NearestOnly = v end, "only the closest target")
switchRow(espPage, "Highlight", ESP.Highlight, function(v) ESP.Highlight = v end, "outline and fill")
switchRow(espPage, "Names", ESP.Names, function(v) ESP.Names = v end, "name above the target")
switchRow(espPage, "Distance", ESP.Distance, function(v) ESP.Distance = v end, "how far away they are")
switchRow(espPage, "Health", ESP.Health, function(v) ESP.Health = v end, "their current HP")
do
    section(espPage, "Colour")
    local r = row(espPage, "ESP Colour", "pick a preset or use the sliders", 204)
    local presets = {
        Color3.fromRGB(236, 236, 240), Color3.fromRGB(255, 70, 70), Color3.fromRGB(255, 160, 40), Color3.fromRGB(255, 235, 60),
        Color3.fromRGB(80, 255, 120), Color3.fromRGB(60, 200, 255), Color3.fromRGB(90, 110, 255), Color3.fromRGB(210, 90, 255),
    }
    for i, c in ipairs(presets) do
        local b = new("TextButton", {
            Size = UDim2.new(0, 20, 0, 20), Position = UDim2.new(1, -212 + (i - 1) * 25, 0.5, -10),
            BackgroundColor3 = c, Text = "", AutoButtonColor = false,
        }, r)
        corner(b, 6)
        stroke(b, THEME.LINE, 1)
        b.MouseButton1Click:Connect(function()
            ESP.Color = c
            ESP.Rainbow = false
            for _, f in ipairs(uiRefresh) do pcall(f) end
        end)
    end
    sliderRow(espPage, "Red", "", function() return math.floor(ESP.Color.R * 255 + 0.5) end, function(v) ESP.Color = Color3.fromRGB(v, ESP.Color.G * 255, ESP.Color.B * 255) end, 0, 255, 1)
    sliderRow(espPage, "Green", "", function() return math.floor(ESP.Color.G * 255 + 0.5) end, function(v) ESP.Color = Color3.fromRGB(ESP.Color.R * 255, v, ESP.Color.B * 255) end, 0, 255, 1)
    sliderRow(espPage, "Blue", "", function() return math.floor(ESP.Color.B * 255 + 0.5) end, function(v) ESP.Color = Color3.fromRGB(ESP.Color.R * 255, ESP.Color.G * 255, v) end, 0, 255, 1)
    switchRow(espPage, "Rainbow", ESP.Rainbow, function(v) ESP.Rainbow = v end, "cycles through every colour")
end

-- UTILITY
section(utilPage, "Counter Notifier")
switchRow(utilPage, "Counter Notifier", Config.CNotify, function(v)
    Config.CNotify = v
    if not v then Config.CNClear() end
end, "highlights and warns when a nearby player uses a counter")
sliderRow(utilPage, "Notifier Range", "how close they must be (studs)", function() return Config.CNRange end, function(v) Config.CNRange = v end, 5, 60, 1)
section(utilPage, "Movement")
switchRow(utilPage, "No Fatigue", Config.NoFatigue, function(v) Config.NoFatigue = v end, "keeps your jump power from dropping")

-- AUTO BLOCK
Config.ABKey = Enum.KeyCode.K
section(abPage, "Auto Block")
local abSwitch
abSwitch = switchRow(abPage, "Auto Block", Config.AutoBlock, function(v)
    Config.AutoBlock = v
    if not v then Config.ABRelease() end
end, "blocks when a nearby enemy starts an M1 or move")
keyRow(abPage, "Keybind", "turns auto block on and off", function() return Config.ABKey end, function(k) Config.ABKey = k end)
section(abPage, "Range")
sliderRow(abPage, "Close Range", "block range for close moves and M1s (studs)", function() return Config.ABClose end, function(v) Config.ABClose = v end, 4, 40, 1)
sliderRow(abPage, "Long Range", "block range for long range moves (studs)", function() return Config.ABLong end, function(v) Config.ABLong = v end, 10, 80, 1)
section(abPage, "Extra")
switchRow(abPage, "Auto M1", Config.ABM1, function(v) Config.ABM1 = v end, "hits right after the block ends")

-- CAMLOCK
section(camPage, "Camlock")
local camFloat, camExecuted = nil, false

local function paintCamFloat()
    if not camFloat then return end
    camFloat.Text = Cam.Enabled and "CAMLOCK\nON" or "CAMLOCK\nOFF"
    camFloat.BackgroundColor3 = Cam.Enabled and Color3.fromRGB(40, 90, 55) or Color3.fromRGB(28, 28, 32)
    local st = camFloat:FindFirstChildOfClass("UIStroke")
    if st then st.Color = Cam.Enabled and THEME.GREEN or THEME.ACCENT end
end

local function setCam(v)
    Cam.Enabled = v and true or false
    Cam.Target = nil
    if v then refreshTargets() end
    paintCamFloat()
end

-- floating camlock button: tap = camlock on/off, drag = move it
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

local function hideCamFloat()
    fd.drag = false
    if camFloat then
        camFloat:Destroy()
        camFloat = nil
    end
end

local function showCamFloat()
    if camFloat then return end
    camFloat = new("TextButton", {
        Size = UDim2.new(0, 70, 0, 70), Position = UDim2.new(0.8, 0, 0.5, -35), BackgroundColor3 = Color3.fromRGB(28, 28, 32),
        Text = "CAMLOCK\nOFF", TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold, TextSize = 11,
        AutoButtonColor = false, ZIndex = 30,
    }, sg)
    corner(camFloat, 35)
    stroke(camFloat, THEME.ACCENT, 2)
    camFloat.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            fd.drag, fd.moved, fd.start, fd.pos = true, false, input.Position, camFloat.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    fd.drag = false
                    if not fd.moved then setCam(not Cam.Enabled) end -- tap = toggle camlock
                end
            end)
        end
    end)
    paintCamFloat()
end

local function execCamlock()
    camExecuted = not camExecuted
    if camExecuted then
        showCamFloat()
        toast("Camlock button added - tap it or press " .. Cam.Key.Name)
    else
        setCam(false)
        hideCamFloat()
        toast("Camlock button removed")
    end
end

buttonRow(camPage, {{"Execute Camlock", execCamlock}})
keyRow(camPage, "Keybind", "turns camlock on and off (after Execute)", function() return Cam.Key end, function(k) Cam.Key = k end)
sliderRow(camPage, "Prediction", "leads moving targets", function() return Config.CamPrediction end, function(v) Config.CamPrediction = v end, 0, 0.5, 0.01)
sliderRow(camPage, "Max Distance", "ignore targets farther than this", function() return Config.CamMaxDist end, function(v) Config.CamMaxDist = v end, 10, 500, 5)

-- SETTINGS
section(settingsPage, "Discord")
buttonRow(settingsPage, {
    {"Copy Discord Link", function()
        local link = Config.DiscordLink
        if not link or link == "" then toast("No Discord link set in the script") return end
        if setclipboard then
            setclipboard(link)
            toast("Discord link copied!")
        else
            toast("Can't copy here - use the box below")
        end
    end},
})
local linkBox = new("TextBox", {
    Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = THEME.ROW, BackgroundTransparency = 0.3, Text = Config.DiscordLink or "",
    PlaceholderText = "(no link set)", TextColor3 = THEME.SUB, PlaceholderColor3 = THEME.SUB, Font = Enum.Font.Gotham,
    TextSize = 11, ClearTextOnFocus = false, TextEditable = false,
}, settingsPage)
corner(linkBox, 10)
stroke(linkBox, THEME.LINE, 1)
place(settingsPage, linkBox)

section(settingsPage, "Menu")
keyRow(settingsPage, "Menu Key", "show or hide the hub", function() return Config.MenuKey end, function(k) Config.MenuKey = k end)

local destroyHub
buttonRow(settingsPage, {{"Destroy HUB", function() destroyHub() end}})

local credit = new("TextLabel", {
    Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, Text = "Creator: bloxplays", TextColor3 = THEME.SUB,
    Font = Enum.Font.Gotham, TextSize = 10,
}, settingsPage)
place(settingsPage, credit)

--// search: hides cards that don't match
searchBox:GetPropertyChangedSignal("Text"):Connect(function()
    local q = string.lower(searchBox.Text)
    for _, it in ipairs(rowIndex) do
        it.frame.Visible = (q == "") or (string.find(string.lower(it.text), q, 1, true) ~= nil)
    end
end)

--// ---------- window behaviour ----------
local setOpen
local minimized, maximized = false, false
local function resizeTo(w, h, centered)
    local props = {Size = UDim2.new(0, w, 0, h)}
    if centered then props.Position = UDim2.new(0.5, -w / 2, 0.5, -h / 2) end
    TweenService:Create(main, TweenInfo.new(0.2, Enum.EasingStyle.Quad), props):Play()
end

minBtn.MouseButton1Click:Connect(function()
    setOpen(false) -- the hub disappears into the floating OG button
end)

maxBtn.MouseButton1Click:Connect(function()
    maximized = not maximized
    minimized = false
    minBtn.Text = "-"
    local v = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or vp
    if maximized then
        curW, curH = v.X - 24, v.Y - 24
    else
        curW, curH = W, H
    end
    resizeTo(curW, curH, true)
end)

local lastClose = 0
closeBtn.MouseButton1Click:Connect(function()
    if tick() - lastClose <= 3 then
        destroyHub()
    else
        lastClose = tick()
        toast("Press × again to destroy")
    end
end)

function destroyHub()
    for _, c in ipairs(connections) do pcall(function() c:Disconnect() end) end
    connections = {}
    Config.AutoBlock = false
    Config.Kyoto = false
    Config.AutoFarm = false
    Config.AFAlive = false
    if Config.FishCleanup then Config.FishCleanup() end
    if Config.CookieCleanup then Config.CookieCleanup() end
    if Config.TrollCleanup then Config.TrollCleanup() end
    _G.OG_KyotoAuto = nil
    if Config.ABRelease then Config.ABRelease() end
    if Config.CNClear then Config.CNClear() end
    Cam.Enabled = false
    setNoclip(false)
    clearESP()
    pcall(function() sg:Destroy() end)
    _G.OG_HUB_Destroy = nil
    pcall(function() script:Destroy() end)
end
_G.OG_HUB_Destroy = destroyHub

-- drag (PC + mobile) from the top bar
local dragging, dragInput, dragStart, startPos = false, nil, nil, nil
track(topbar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end))
track(UIS.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end))
track(RunService.RenderStepped:Connect(function()
    if dragging and dragInput and dragStart then
        local d = dragInput.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
    end
end))

--// floating OG button: drag it anywhere, tap it to open the hub (minimize sends the hub back into it)
local pill = new("TextButton", {
    Name = "Launcher", Size = UDim2.new(0, 104, 0, 36), Position = UDim2.new(0, 16, 0.5, -18),
    BackgroundColor3 = Color3.fromRGB(24, 24, 27), BackgroundTransparency = 0.05, Text = "", AutoButtonColor = false, ZIndex = 40,
}, sg)
corner(pill, 18)
stroke(pill, THEME.ACCENT, 2)
new("TextLabel", {
    Size = UDim2.new(0, 28, 0, 28), Position = UDim2.new(0, 4, 0.5, -14), BackgroundColor3 = Color3.fromRGB(52, 52, 58),
    Text = "OG", TextColor3 = THEME.ACCENT, Font = Enum.Font.GothamBold, TextSize = 11, ZIndex = 41,
}, pill)
corner(pill:FindFirstChildOfClass("TextLabel"), 14)
new("TextLabel", {
    Size = UDim2.new(1, -44, 1, 0), Position = UDim2.new(0, 40, 0, 0), BackgroundTransparency = 1, Text = "OG HUB",
    TextColor3 = THEME.TEXT, Font = Enum.Font.GothamSemibold, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 41,
}, pill)
setOpen = function(v)
    main.Visible = v
end

local pd = {drag = false, moved = false}
pill.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        pd.drag, pd.moved, pd.start, pd.pos = true, false, input.Position, pill.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                pd.drag = false
                if not pd.moved then setOpen(true) end -- tap = open the hub (never closes it)
            end
        end)
    end
end)
track(UIS.InputChanged:Connect(function(input)
    if pd.drag and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local d = input.Position - pd.start
        if d.Magnitude > 8 then pd.moved = true end
        if pd.moved then
            pill.Position = UDim2.new(pd.pos.X.Scale, pd.pos.X.Offset + d.X, pd.pos.Y.Scale, pd.pos.Y.Offset + d.Y)
        end
    end
end))

-- keybinds: menu key + camlock key + auto block key
track(UIS.InputBegan:Connect(function(i, gpe)
    if gpe then return end
    if i.KeyCode == Config.MenuKey then
        setOpen(not main.Visible)
    elseif i.KeyCode == Cam.Key then
        if camExecuted then setCam(not Cam.Enabled) end
    elseif i.KeyCode == Config.ABKey then
        abSwitch.toggle()
    end
end))

selectTab("Combat")


--// MAIN LOGIC
local function onCharacter(char)
    local hum = char:WaitForChild("Humanoid")
    local root = char:WaitForChild("HumanoidRootPart")
    local animConn = hum.AnimationPlayed:Connect(function(track)
        if track.Animation.AnimationId == dashAnimID and Config.Enabled then
            local targetPos = getClosestTarget()
            if targetPos then
                hum.AutoRotate = false
                root.CFrame = CFrame.lookAt(root.Position, Vector3.new(targetPos.X, root.Position.Y, targetPos.Z))
            end

            task.spawn(function()
                if Config.TweenBackDist > 0 then
                    if activeTween then activeTween:Cancel() end
                    activeTween = TweenService:Create(root, TweenInfo.new(Config.TweenSpeed, Enum.EasingStyle.Cubic), {CFrame = root.CFrame * CFrame.new(0, 0, Config.TweenBackDist)})
                    activeTween:Play()
                end
            end)

            task.spawn(function()
                setNoclip(true); task.wait(Config.Delay)
                if activeTween then activeTween:Cancel(); activeTween = nil end
                executeDash()
                applyTwist(root, hum)
                task.wait(Config.DashDuration)
                setNoclip(false)
            end)
        end
    end)
    table.insert(connections, animConn)
end

if player.Character then onCharacter(player.Character) end
table.insert(connections, player.CharacterAdded:Connect(onCharacter))
