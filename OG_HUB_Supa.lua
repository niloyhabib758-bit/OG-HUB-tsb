-- Supa Tech V2
-- Creator: BLOXPLAYSROBLOX
-- Discord: https://discord.gg/7byT575DP
-- Support popup (shows first, script runs after it closes)
do
    local YT = "https://www.youtube.com/@Bloxplaysroblox"
    local plrs = game:GetService("Players")
    local pg = plrs.LocalPlayer:WaitForChild("PlayerGui")
    local g = Instance.new("ScreenGui")
    g.Name = "SupaSupportPopup"
    g.ResetOnSpawn = false
    g.DisplayOrder = 10000
    g.IgnoreGuiInset = true
    if not pcall(function() g.Parent = (gethui and gethui()) or game:GetService("CoreGui") end) or not g.Parent then
        g.Parent = pg
    end

    local f = Instance.new("Frame", g)
    f.Size = UDim2.new(0, 260, 0, 140)
    f.Position = UDim2.new(0.5, -130, 0.5, -70)
    f.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    f.BorderSizePixel = 0
    Instance.new("UICorner", f)
    local st = Instance.new("UIStroke", f)
    st.Thickness = 2
    st.Color = Color3.fromRGB(60, 60, 60)

    local ttl = Instance.new("TextLabel", f)
    ttl.Size = UDim2.new(1, 0, 0, 28)
    ttl.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    ttl.Text = "SUPA"
    ttl.Font = Enum.Font.Michroma
    ttl.TextSize = 12
    ttl.TextColor3 = Color3.new(1, 1, 1)
    Instance.new("UICorner", ttl)

    local msg = Instance.new("TextLabel", f)
    msg.Size = UDim2.new(0.9, 0, 0, 46)
    msg.Position = UDim2.new(0.05, 0, 0, 34)
    msg.BackgroundTransparency = 1
    msg.TextWrapped = true
    msg.Text = "Hey! Please support me on YouTube and sub!"
    msg.Font = Enum.Font.SourceSansBold
    msg.TextSize = 15
    msg.TextColor3 = Color3.new(1, 1, 1)

    local function btn(text, x, w, color)
        local b = Instance.new("TextButton", f)
        b.Size = UDim2.new(w, 0, 0, 28)
        b.Position = UDim2.new(x, 0, 0, 92)
        b.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        b.Text = text
        b.TextColor3 = color or Color3.new(1, 1, 1)
        b.Font = Enum.Font.SourceSansBold
        b.TextSize = 13
        Instance.new("UICorner", b)
        return b
    end
    local copyB = btn("Copy YouTube Link", 0.05, 0.55)
    local contB = btn("Continue", 0.65, 0.3, Color3.new(0, 1, 0))

    local done = false
    local function finish()
        if done then return end
        done = true
        pcall(function() g:Destroy() end)
    end
    local copied = false
    local rng = Random.new()
    local function dodge()
        if copied or done then return end
        local cur = contB.Position
        for _ = 1, 15 do
            local x, y = rng:NextInteger(5, 177), rng:NextInteger(36, 108)
            local overlapCopy = (x < 160 and y > 82)
            local nearOld = math.abs(x - cur.X.Offset) < 50 and math.abs(y - cur.Y.Offset) < 20
            if not overlapCopy and not nearOld then
                contB.Position = UDim2.new(0, x, 0, y)
                return
            end
        end
        contB.Position = UDim2.new(0, 177, 0, 40)
    end
    contB.Position = UDim2.new(0, 169, 0, 92)
    contB.Size = UDim2.new(0, 78, 0, 28)
    contB.ZIndex = 5
    local trolling = false
    local function nicetry()
        if trolling or done then return end
        trolling = true
        local txt = Instance.new("TextLabel", g)
        txt.Size = UDim2.new(1, 0, 0, 60)
        txt.Position = UDim2.new(0, 0, 0.5, -190)
        txt.BackgroundTransparency = 1
        txt.Text = "heh nice try"
        txt.Font = Enum.Font.GothamBold
        txt.TextSize = 42
        txt.TextColor3 = Color3.new(1, 1, 1)
        txt.TextStrokeTransparency = 0
        txt.ZIndex = 50
        local img = Instance.new("ImageLabel", g)
        img.Size = UDim2.new(0, 200, 0, 200)
        img.Position = UDim2.new(0.5, -100, 0.5, -125)
        img.BackgroundTransparency = 1
        img.Image = "rbxassetid://82862837472486"
        img.ScaleType = Enum.ScaleType.Fit
        img.ZIndex = 50
        task.delay(2, function()
            pcall(function() txt:Destroy() end)
            pcall(function() img:Destroy() end)
            trolling = false
        end)
    end
    contB.MouseButton1Click:Connect(function()
        if copied then finish() else nicetry() end
    end)
    -- keeps flying around randomly until the link is copied
    task.spawn(function()
        local TS = game:GetService("TweenService")
        while not copied and not done do
            local x, y = rng:NextInteger(5, 177), rng:NextInteger(36, 108)
            if not (x < 160 and y > 82) then
                local tw = TS:Create(contB, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = UDim2.new(0, x, 0, y)})
                tw:Play()
                task.wait(0.45)
            else
                task.wait()
            end
        end
        if not done then
            TS:Create(contB, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {Position = UDim2.new(0, 169, 0, 92)}):Play()
        end
    end)
    copyB.MouseButton1Click:Connect(function()
        local ok = pcall(function() setclipboard(YT) end)
        if not ok then print(YT) end
        copied = true
        copyB.Text = ok and "Copied! Thanks :)" or "Link in console"
        contB.TextColor3 = Color3.new(0, 1, 0)
    end)

    while not done do task.wait(0.1) end
end


local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer

if _G.OGSupaStop then pcall(_G.OGSupaStop) end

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

local DISCORD = "https://discord.gg/7byT575DP"
local CREATOR = "BLOXPLAYSROBLOX"

local oldGui = (gethui and gethui()) or game:GetService("CoreGui")
pcall(function() local o = oldGui:FindFirstChild("SupaTechV2_UI") if o then o:Destroy() end end)
pcall(function() local o = LocalPlayer.PlayerGui:FindFirstChild("SupaTechV2_UI") if o then o:Destroy() end end)

local gui = Instance.new("ScreenGui")
gui.Name = "SupaTechV2_UI"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.DisplayOrder = 9999
if not pcall(function() gui.Parent = (gethui and gethui()) or game:GetService("CoreGui") end) or not gui.Parent then
    gui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

local MAIN_H = 156
local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0, 200, 0, MAIN_H)
main.Position = UDim2.new(0.5, -100, 0.3, 0)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
main.BorderSizePixel = 0
Instance.new("UICorner", main)
local mStroke = Instance.new("UIStroke", main)
mStroke.Thickness = 2
mStroke.Color = Color3.fromRGB(60, 60, 60)

local header = Instance.new("Frame", main)
header.Size = UDim2.new(1, 0, 0, 25)
header.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
Instance.new("UICorner", header)
local title = Instance.new("TextLabel", header)
title.Size = UDim2.new(1, -55, 1, 0)
title.Text = "SUPA"
title.Font = Enum.Font.Michroma
title.TextSize = 12
title.BackgroundTransparency = 1
title.TextColor3 = Color3.new(1, 1, 1)

local arrowBtn = Instance.new("TextButton", header)
arrowBtn.Size = UDim2.new(0, 22, 0, 22)
arrowBtn.Position = UDim2.new(1, -48, 0, 1)
arrowBtn.Text = ">"
arrowBtn.BackgroundTransparency = 1
arrowBtn.TextColor3 = Color3.new(1, 1, 1)

local minimize = Instance.new("TextButton", header)
minimize.Size = UDim2.new(0, 22, 0, 22)
minimize.Position = UDim2.new(1, -24, 0, 1)
minimize.Text = "-"
minimize.TextColor3 = Color3.new(1, 1, 1)
minimize.BackgroundTransparency = 1

local settingsFrame = Instance.new("Frame", main)
settingsFrame.Size = UDim2.new(0, 150, 0, 60)
settingsFrame.Position = UDim2.new(1, 10, 0, 0)
settingsFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
settingsFrame.Visible = false
Instance.new("UICorner", settingsFrame)
local sStroke = Instance.new("UIStroke", settingsFrame)
sStroke.Thickness = 2
sStroke.Color = Color3.fromRGB(60, 60, 60)

do
    local l = Instance.new("TextLabel", settingsFrame)
    l.Size = UDim2.new(0.5, 0, 0, 20)
    l.Position = UDim2.new(0.05, 0, 0.1, 0)
    l.Text = "Cooldown:"
    l.BackgroundTransparency = 1
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextSize = 10
    l.Font = Enum.Font.SourceSansBold
    l.TextColor3 = Color3.new(1, 1, 1)
    local b = Instance.new("TextBox", settingsFrame)
    b.Size = UDim2.new(0.35, 0, 0, 16)
    b.Position = UDim2.new(0.55, 0, 0.14, 0)
    b.Text = tostring(cooldownSeconds)
    b.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    b.TextSize = 10
    b.TextColor3 = Color3.new(1, 1, 1)
    Instance.new("UICorner", b)
    b.FocusLost:Connect(function()
        local v = tonumber(b.Text)
        if v and v >= 0 then cooldownSeconds = v b.Text = tostring(v) else b.Text = tostring(cooldownSeconds) end
    end)
    local hint = Instance.new("TextLabel", settingsFrame)
    hint.Size = UDim2.new(0.9, 0, 0, 16)
    hint.Position = UDim2.new(0.05, 0, 0.62, 0)
    hint.Text = "Menu key: L"
    hint.BackgroundTransparency = 1
    hint.TextSize = 9
    hint.TextColor3 = Color3.fromRGB(150, 150, 150)
end

local function makeButton(text, y, color)
    local b = Instance.new("TextButton", main)
    b.Size = UDim2.new(0.9, 0, 0, 24)
    b.Position = UDim2.new(0.05, 0, 0, y)
    b.Text = text
    b.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    b.TextColor3 = color or Color3.new(1, 1, 1)
    b.TextSize = 12
    b.Font = Enum.Font.SourceSansBold
    Instance.new("UICorner", b)
    return b
end

local toggleButton = makeButton("STATUS: ON", 30, Color3.new(0, 1, 0))
toggleButton.MouseButton1Click:Connect(function()
    toggleEnabled = not toggleEnabled
    toggleButton.Text = toggleEnabled and "STATUS: ON" or "STATUS: OFF"
    toggleButton.TextColor3 = toggleEnabled and Color3.new(0, 1, 0) or Color3.new(1, 0, 0)
end)

local discordBtn = makeButton("Copy Discord", 58)
discordBtn.MouseButton1Click:Connect(function()
    local ok = pcall(function() setclipboard(DISCORD) end)
    discordBtn.Text = ok and "Copied!" or "Link in console"
    if not ok then print(DISCORD) end
    task.delay(1.2, function() discordBtn.Text = "Copy Discord" end)
end)

local destroyBtn = makeButton("Destroy GUI", 86, Color3.new(1, 0, 0))

local credit = Instance.new("TextLabel", main)
credit.Size = UDim2.new(1, 0, 0, 14)
credit.Position = UDim2.new(0, 0, 0, 138)
credit.Text = "Creator: " .. CREATOR
credit.TextColor3 = Color3.fromRGB(150, 150, 150)
credit.BackgroundTransparency = 1
credit.TextSize = 10
credit.Font = Enum.Font.SourceSansBold

arrowBtn.MouseButton1Click:Connect(function()
    settingsFrame.Visible = not settingsFrame.Visible
    arrowBtn.Text = settingsFrame.Visible and "<" or ">"
end)

local bodyItems = {toggleButton, discordBtn, destroyBtn, credit}
local minimized = false
minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    for _, o in ipairs(bodyItems) do o.Visible = not minimized end
    main.Size = minimized and UDim2.new(0, 200, 0, 25) or UDim2.new(0, 200, 0, MAIN_H)
    minimize.Text = minimized and "+" or "-"
    if minimized then settingsFrame.Visible = false arrowBtn.Text = ">" end
end)

-- drag (PC + mobile)
local dragToggle, dragInput, dragStart, startPos
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragToggle = true
        dragStart = input.Position
        startPos = main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragToggle = false end
        end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
        if dragToggle then
            local d = input.Position - dragStart
            main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end
end)

local keyConn = UserInputService.InputBegan:Connect(function(i, gpe)
    if not gpe and i.KeyCode == Enum.KeyCode.L then
        main.Visible = not main.Visible
        if not main.Visible then settingsFrame.Visible = false arrowBtn.Text = ">" end
    end
end)

local cdTrack = Instance.new("Frame", main)
cdTrack.Size = UDim2.new(0.9, 0, 0, 16)
cdTrack.Position = UDim2.new(0.05, 0, 0, 116)
cdTrack.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
cdTrack.BorderSizePixel = 0
cdTrack.ClipsDescendants = true
Instance.new("UICorner", cdTrack)
local cdFill = Instance.new("Frame", cdTrack)
cdFill.Size = UDim2.new(1, 0, 1, 0)
cdFill.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
cdFill.BorderSizePixel = 0
local cdText = Instance.new("TextLabel", cdTrack)
cdText.Size = UDim2.new(1, 0, 1, 0)
cdText.BackgroundTransparency = 1
cdText.Text = "READY"
cdText.TextSize = 11
cdText.Font = Enum.Font.SourceSansBold
cdText.TextColor3 = Color3.new(1, 1, 1)
cdText.ZIndex = 2
table.insert(bodyItems, cdTrack)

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

        task.spawn(function()
            cdFill.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
            cdFill.Size = UDim2.new(1, 0, 1, 0)
            TweenService:Create(cdFill, TweenInfo.new(3, Enum.EasingStyle.Linear), {Size = UDim2.new(0, 0, 1, 0)}):Play()
            for i = 3, 1, -1 do
                cdText.Text = tostring(i)
                task.wait(1)
            end
            cdText.Text = "READY"
            cdFill.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
            cdFill.Size = UDim2.new(1, 0, 1, 0)
            inCooldown = false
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


local function stopAll()
    toggleEnabled = false
    pcall(clearConnections)
    pcall(function() charAddedConn:Disconnect() end)
    pcall(function() keyConn:Disconnect() end)
    pcall(function() gui:Destroy() end)
    _G.OGSupaStop = nil
end
_G.OGSupaStop = stopAll
destroyBtn.MouseButton1Click:Connect(stopAll)
