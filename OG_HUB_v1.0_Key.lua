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

--// ================= KEY SYSTEM =================
--// Change the keys below. Add as many as you want.
Config.KeyRequired = true
Config.Keys = {"SUB2OGBRUH"}
Config.KeyFile = "OG_HUB_key.txt"   -- remembers a correct key so you only type it once
Config.KeyLink = "https://sub4unlock.com/S/c7y0v"   -- put your key link here (Linkvertise, pastebin, etc.) for the "Get Link" button

local function keyValid(k)
    k = (tostring(k or "")):gsub("%s", "")
    for _, v in ipairs(Config.Keys) do
        if k == v then return true end
    end
    return false
end

if Config.KeyRequired then
    local passed = false
    if readfile and isfile then
        pcall(function()
            if isfile(Config.KeyFile) and keyValid(readfile(Config.KeyFile)) then passed = true end
        end)
    end

    if not passed then
        local CG = game:GetService("CoreGui")
        pcall(function()
            local old = CG:FindFirstChild("OG_HUB_KEY")
            if old then old:Destroy() end
        end)

        local ksg = Instance.new("ScreenGui")
        ksg.Name = "OG_HUB_KEY"
        ksg.ResetOnSpawn = false
        ksg.IgnoreGuiInset = true
        ksg.DisplayOrder = 100
        if not pcall(function() ksg.Parent = CG end) then
            ksg.Parent = player:WaitForChild("PlayerGui")
        end

        local function mk(class, props, parent)
            local o = Instance.new(class)
            for k, v in pairs(props) do o[k] = v end
            o.Parent = parent
            return o
        end
        local function rnd(o, r) mk("UICorner", {CornerRadius = UDim.new(0, r)}, o) end

        local box = mk("Frame", {
            Size = UDim2.new(0, 300, 0, 176), Position = UDim2.new(0.5, -150, 0.5, -88),
            BackgroundColor3 = Color3.fromRGB(34, 34, 38), BorderSizePixel = 0,
        }, ksg)
        rnd(box, 16)
        mk("UIStroke", {Color = Color3.fromRGB(8, 8, 10), Thickness = 2}, box)

        mk("TextLabel", {
            Size = UDim2.new(1, -50, 0, 22), Position = UDim2.new(0, 16, 0, 12), BackgroundTransparency = 1,
            Text = "OG HUB  |  Key System", TextColor3 = Color3.fromRGB(245, 245, 248),
            Font = Enum.Font.GothamBold, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left,
        }, box)
        local xBtn = mk("TextButton", {
            Size = UDim2.new(0, 28, 0, 28), Position = UDim2.new(1, -36, 0, 9), BackgroundTransparency = 1,
            Text = "×", TextColor3 = Color3.fromRGB(245, 245, 248), Font = Enum.Font.GothamBold, TextSize = 20,
        }, box)

        local input = mk("TextBox", {
            Size = UDim2.new(1, -32, 0, 34), Position = UDim2.new(0, 16, 0, 46),
            BackgroundColor3 = Color3.fromRGB(46, 46, 52), Text = "", PlaceholderText = "Enter key...",
            TextColor3 = Color3.fromRGB(245, 245, 248), PlaceholderColor3 = Color3.fromRGB(175, 175, 184),
            Font = Enum.Font.Gotham, TextSize = 13, ClearTextOnFocus = false,
        }, box)
        rnd(input, 10)
        mk("UIStroke", {Color = Color3.fromRGB(78, 78, 86), Thickness = 1}, input)

        local status = mk("TextLabel", {
            Size = UDim2.new(1, -32, 0, 16), Position = UDim2.new(0, 16, 0, 84), BackgroundTransparency = 1,
            Text = "Get the key from our Discord", TextColor3 = Color3.fromRGB(175, 175, 184),
            Font = Enum.Font.Gotham, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left,
        }, box)

        local verify = mk("TextButton", {
            Size = UDim2.new(0.5, -20, 0, 34), Position = UDim2.new(0, 16, 0, 118),
            BackgroundColor3 = Color3.fromRGB(236, 236, 240), Text = "Verify", TextColor3 = Color3.fromRGB(30, 30, 34),
            Font = Enum.Font.GothamBold, TextSize = 13,
        }, box)
        rnd(verify, 10)
        local getKey = mk("TextButton", {
            Size = UDim2.new(0.5, -20, 0, 34), Position = UDim2.new(0.5, 4, 0, 118),
            BackgroundColor3 = Color3.fromRGB(78, 78, 86), Text = "Get Key", TextColor3 = Color3.fromRGB(245, 245, 248),
            Font = Enum.Font.GothamBold, TextSize = 13,
        }, box)
        rnd(getKey, 10)

        local done = Instance.new("BindableEvent")
        local result = false

        local function say(msg, bad)
            status.Text = msg
            status.TextColor3 = bad and Color3.fromRGB(255, 110, 110) or Color3.fromRGB(80, 255, 120)
        end

        local function submit()
            if keyValid(input.Text) then
                if writefile then pcall(function() writefile(Config.KeyFile, (input.Text:gsub("%s", ""))) end) end
                say("Key accepted!", false)
                result = true
                task.wait(0.4)
                done:Fire()
            else
                say("Wrong key, try again", true)
            end
        end

        verify.MouseButton1Click:Connect(submit)
        input.FocusLost:Connect(function(enter) if enter then submit() end end)
        -- Get Key opens a small popup with 2 buttons
        local pop = mk("Frame", {
            Size = UDim2.new(0, 300, 0, 96), Position = UDim2.new(0.5, -150, 0.5, 96), Visible = false,
            BackgroundColor3 = Color3.fromRGB(34, 34, 38), BorderSizePixel = 0,
        }, ksg)
        rnd(pop, 16)
        mk("UIStroke", {Color = Color3.fromRGB(8, 8, 10), Thickness = 2}, pop)
        local function popBtn(text, y, fn)
            local b = mk("TextButton", {
                Size = UDim2.new(1, -32, 0, 32), Position = UDim2.new(0, 16, 0, y),
                BackgroundColor3 = Color3.fromRGB(236, 236, 240), Text = text, TextColor3 = Color3.fromRGB(30, 30, 34),
                Font = Enum.Font.GothamBold, TextSize = 13,
            }, pop)
            rnd(b, 10)
            b.MouseButton1Click:Connect(fn)
        end
        local function copyLink(link, what)
            if not link or link == "" then say("No " .. what .. " set in the script", true) return end
            if setclipboard then
                setclipboard(link)
                say(what .. " copied, paste it in your browser", false)
            else
                say(link, false)
            end
        end
        popBtn("Get Link", 14, function() copyLink(Config.KeyLink, "link") end)
        popBtn("Get link from Discord", 52, function() copyLink(Config.DiscordLink, "Discord link") end)
        getKey.MouseButton1Click:Connect(function() pop.Visible = not pop.Visible end)
        xBtn.MouseButton1Click:Connect(function() done:Fire() end)

        done.Event:Wait()
        pcall(function() ksg:Destroy() end)
        passed = result
    end

    if not passed then return end
end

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
local W = math.min(580, vp.X - 20)
local H = math.min(350, vp.Y - 20)
local curW, curH = W, H
local SIDEBAR = 150
local TOP = 52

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
corner(main, 14)
stroke(main, THEME.BLACK, 2)

--// background: anime image + gray/white tint + black corner lines (all behind the UI)
local ANIME_BG_ID = 102142071162715
local bgImage = new("ImageLabel", {
    Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Image = "rbxassetid://" .. ANIME_BG_ID,
    ScaleType = Enum.ScaleType.Crop, ImageTransparency = 0.3,
}, main)
corner(bgImage, 14)
local tint = new("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0}, main)
corner(tint, 14)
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
local CL = 30
cornerLine(0, 0, 0, 0, CL, 3); cornerLine(0, 0, 0, 0, 3, CL)             -- top-left
cornerLine(1, 0, -CL, 0, CL, 3); cornerLine(1, 0, -3, 0, 3, CL)          -- top-right
cornerLine(0, 1, 0, -3, CL, 3); cornerLine(0, 1, 0, -CL, 3, CL)          -- bottom-left
cornerLine(1, 1, -CL, -3, CL, 3); cornerLine(1, 1, -3, -CL, 3, CL)       -- bottom-right

--// top bar: title + subtitle + version badge, window buttons on the right
local topbar = new("Frame", {Size = UDim2.new(1, 0, 0, TOP), BackgroundColor3 = THEME.BG, BackgroundTransparency = 0.35, BorderSizePixel = 0}, main)
new("TextLabel", {
    Size = UDim2.new(0, 80, 0, 20), Position = UDim2.new(0, 16, 0, 8), BackgroundTransparency = 1, Text = "OG HUB",
    TextColor3 = THEME.TEXT, Font = Enum.Font.GothamBold, TextSize = 16, TextXAlignment = Enum.TextXAlignment.Left,
}, topbar)
new("TextLabel", {
    Size = UDim2.new(0, 130, 0, 14), Position = UDim2.new(0, 16, 0, 29), BackgroundTransparency = 1, Text = "TSB Combat Suite",
    TextColor3 = THEME.SUB, Font = Enum.Font.Gotham, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left,
}, topbar)
local badge = new("TextLabel", {
    Size = UDim2.new(0, 38, 0, 22), Position = UDim2.new(0, 100, 0, 9), BackgroundColor3 = THEME.ACCENT, Text = "v1",
    TextColor3 = Color3.fromRGB(30, 30, 34), Font = Enum.Font.GothamBold, TextSize = 12,
}, topbar)
corner(badge, 11)

local function topBtn(text, xOff)
    return new("TextButton", {
        Size = UDim2.new(0, 30, 0, 30), Position = UDim2.new(1, xOff, 0.5, -15), BackgroundTransparency = 1,
        Text = text, TextColor3 = THEME.TEXT, Font = Enum.Font.GothamBold, TextSize = 18,
    }, topbar)
end
local closeBtn = topBtn("×", -40)
local maxBtn = topBtn("□", -76)
local minBtn = topBtn("-", -112)
new("Frame", {Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), BackgroundColor3 = THEME.LINE, BorderSizePixel = 0}, topbar)

--// sidebar (search + collapsible groups)
local side = new("Frame", {
    Size = UDim2.new(0, SIDEBAR, 1, -TOP), Position = UDim2.new(0, 0, 0, TOP),
    BackgroundColor3 = THEME.SIDE, BackgroundTransparency = 0.35, BorderSizePixel = 0,
}, main)

local searchBox = new("TextBox", {
    Size = UDim2.new(1, -20, 0, 34), Position = UDim2.new(0, 10, 0, 10), BackgroundColor3 = THEME.ROW, BackgroundTransparency = 0.2, Text = "",
    PlaceholderText = "Search", TextColor3 = THEME.TEXT, PlaceholderColor3 = THEME.SUB, Font = Enum.Font.Gotham,
    TextSize = 13, ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left,
}, side)
corner(searchBox, 10)
stroke(searchBox, THEME.LINE, 1)
new("UIPadding", {PaddingLeft = UDim.new(0, 12)}, searchBox)

-- scrollable list under the search box (groups + tabs)
local sideList = new("ScrollingFrame", {
    Size = UDim2.new(1, 0, 1, -52), Position = UDim2.new(0, 0, 0, 52), BackgroundTransparency = 1, BorderSizePixel = 0,
    ScrollBarThickness = 3, ScrollBarImageColor3 = THEME.ACCENT, CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, side)
new("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, sideList)
new("UIPadding", {PaddingTop = UDim.new(0, 2), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 12), PaddingBottom = UDim.new(0, 10)}, sideList)

local content = new("Frame", {
    Size = UDim2.new(1, -SIDEBAR, 1, -TOP), Position = UDim2.new(0, SIDEBAR, 0, TOP),
    BackgroundTransparency = 1,
}, main)

-- toast (small popup at the bottom)
local toastLbl = new("TextLabel", {
    Size = UDim2.new(0, 240, 0, 26), Position = UDim2.new(0.5, -120 + SIDEBAR / 2, 1, -38),
    BackgroundColor3 = Color3.fromRGB(24, 24, 27), TextColor3 = THEME.TEXT, Font = Enum.Font.GothamSemibold,
    TextSize = 12, Visible = false, ZIndex = 20,
}, main)
corner(toastLbl, 13)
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
    new("UIPadding", {PaddingTop = UDim.new(0, 12), PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 16), PaddingBottom = UDim.new(0, 48)}, sf)
    return sf
end

-- collapsible sidebar group (like "Techs" in the reference)
local function sideGroup(title)
    local g = {btns = {}, open = true}
    local hdr = new("TextButton", {
        Size = UDim2.new(1, 0, 0, 24), BackgroundTransparency = 1, Text = title, TextColor3 = THEME.SUB,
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
        Size = UDim2.new(1, 0, 0, 38), BackgroundColor3 = Color3.fromRGB(92, 92, 100), BackgroundTransparency = 1,
        Text = "         " .. name, TextColor3 = THEME.SUB, Font = Enum.Font.GothamSemibold, TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left, AutoButtonColor = false,
    }, sideList)
    corner(btn, 12)
    place(sideList, btn)
    tabButtons[name] = {btn = btn, setIconColor = makeIcon(btn, glyph)}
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
        Size = UDim2.new(1, 0, 0, hasDesc and 60 or 44), BackgroundColor3 = THEME.ROW, BackgroundTransparency = 0.3, BorderSizePixel = 0,
    }, page)
    corner(f, 12)
    stroke(f, THEME.LINE, 1)
    new("TextLabel", {
        Size = UDim2.new(1, -(ctrlW + 30), 0, 18), Position = UDim2.new(0, 14, 0, hasDesc and 9 or 13), BackgroundTransparency = 1,
        Text = text, TextColor3 = THEME.TEXT, Font = Enum.Font.GothamBold, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, f)
    if hasDesc then
        new("TextLabel", {
            Size = UDim2.new(1, -(ctrlW + 30), 0, 28), Position = UDim2.new(0, 14, 0, 27), BackgroundTransparency = 1,
            Text = desc, TextColor3 = THEME.SUB, Font = Enum.Font.Gotham, TextSize = 11, TextWrapped = true,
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
        Size = UDim2.new(0, 46, 0, 24), Position = UDim2.new(1, -58, 0.5, -12),
        BackgroundColor3 = state and THEME.ACCENT or THEME.OFF, Text = "", AutoButtonColor = false,
    }, parent)
    corner(btn, 12)
    local knob = new("Frame", {
        Size = UDim2.new(0, 18, 0, 18), Position = state and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9),
        BackgroundColor3 = state and KNOB_ON or KNOB_OFF, BorderSizePixel = 0,
    }, btn)
    corner(knob, 9)
    local api = {button = btn}
    function api.paint(v)
        state = v and true or false
        local ti = TweenInfo.new(0.15)
        TweenService:Create(btn, ti, {BackgroundColor3 = state and THEME.ACCENT or THEME.OFF}):Play()
        TweenService:Create(knob, ti, {
            Position = state and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9),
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
    local r = row(page, text, desc, 58)
    return makeSwitch(r, initial, onChange)
end

local function fmt(v) return tostring(math.floor(v * 1000 + 0.5) / 1000) end

-- slider with an editable value on the left (like the reference)
local function sliderRow(page, text, desc, get, set, min, max, step)
    local r = row(page, text, desc, 196)
    local valBox = new("TextBox", {
        Size = UDim2.new(0, 46, 0, 22), Position = UDim2.new(1, -196, 0.5, -11), BackgroundTransparency = 1,
        Text = fmt(get()), TextColor3 = THEME.SUB, Font = Enum.Font.GothamSemibold, TextSize = 12, ClearTextOnFocus = false,
    }, r)
    local bar = new("Frame", {Size = UDim2.new(0, 110, 0, 4), Position = UDim2.new(1, -136, 0.5, -2), BackgroundColor3 = THEME.OFF, BorderSizePixel = 0}, r)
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
    local r = row(page, text, desc, 100)
    local tb = new("TextBox", {
        Size = UDim2.new(0, 84, 0, 26), Position = UDim2.new(1, -96, 0.5, -13), BackgroundColor3 = THEME.OFF,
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
    local f = new("Frame", {Size = UDim2.new(1, 0, 0, 36), BackgroundTransparency = 1}, page)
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
    local r = row(page, label, desc, 84)
    local b = new("TextButton", {
        Size = UDim2.new(0, 70, 0, 26), Position = UDim2.new(1, -82, 0.5, -13), BackgroundColor3 = THEME.ACCENT,
        Text = "Run", TextColor3 = Color3.fromRGB(30, 30, 34), Font = Enum.Font.GothamBold, TextSize = 12,
    }, r)
    corner(b, 13)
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
local ESP = {Enabled = false, NearestOnly = true, Highlight = true, Names = true, Distance = true, Health = true}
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

--// ---------- build pages ----------
local grpMain = sideGroup("Main")
local combatPage = addTab("Combat", grpMain, "⚔️")
local configPage = addTab("Configs", grpMain, "📁")
local grpExtras = sideGroup("Extras")
local espPage = addTab("ESP", grpExtras, "👁️")
local camPage = addTab("Camlock", grpExtras, "ring")
local settingsPage = addTab("Settings", grpExtras, "⚙️")

-- COMBAT
section(combatPage, "Dash")
switchRow(combatPage, "Instant Twisted Dash", Config.Enabled, function(v) Config.Enabled = v end,
    "Auto-aims and twists when you dash")
section(combatPage, "Techs")
runOnceRow(combatPage, "No CD Dash", "NoCDDash", "Dash with no cooldown (adds its own small toggle)")
runOnceRow(combatPage, "Combat GUI", "CombatGUI", "Auto block, counter notifier and more")
scriptToggleRow(combatPage, "Supa Script", "SupaScript", "Supa Tech V2, runs with no window")
scriptToggleRow(combatPage, "Loop Dash Script", "LoopDash", "Lethal loop dash, jump 0 and delay 0.395")
runOnceRow(combatPage, "Kiba", "Kiba", "Kiba tech, loads hidden")
runOnceRow(combatPage, "Supax Tech", "SupaxTech", "Supax tech")

-- CONFIGS
local savedKeys = {"Delay", "TweenBackDist", "TweenSpeed", "DashDuration", "Angle1", "Angle2", "Angle3", "Angle4", "TwistDelay", "AimRange", "NoclipRange", "NoclipEnabled", "CamPrediction", "CamMaxDist"}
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
local minimized, maximized = false, false
local function resizeTo(w, h, centered)
    local props = {Size = UDim2.new(0, w, 0, h)}
    if centered then props.Position = UDim2.new(0.5, -w / 2, 0.5, -h / 2) end
    TweenService:Create(main, TweenInfo.new(0.2, Enum.EasingStyle.Quad), props):Play()
end

minBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    minBtn.Text = minimized and "+" or "-"
    resizeTo(curW, minimized and TOP or curH)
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

--// launcher pill at the top ("Open OG HUB"), like the reference
local pill = new("TextButton", {
    Name = "Launcher", Size = UDim2.new(0, 220, 0, 44), Position = UDim2.new(0.5, -110, 0, 6),
    BackgroundColor3 = Color3.fromRGB(24, 24, 27), BackgroundTransparency = 0.05, Text = "", AutoButtonColor = false, ZIndex = 40,
}, sg)
corner(pill, 22)
stroke(pill, THEME.ACCENT, 2)
new("TextLabel", {
    Size = UDim2.new(0, 34, 0, 34), Position = UDim2.new(0, 5, 0.5, -17), BackgroundColor3 = Color3.fromRGB(52, 52, 58),
    Text = "OG", TextColor3 = THEME.ACCENT, Font = Enum.Font.GothamBold, TextSize = 12, ZIndex = 41,
}, pill)
corner(pill:FindFirstChildOfClass("TextLabel"), 17)
local pillText = new("TextLabel", {
    Size = UDim2.new(1, -52, 1, 0), Position = UDim2.new(0, 48, 0, 0), BackgroundTransparency = 1, Text = "Open OG HUB",
    TextColor3 = THEME.TEXT, Font = Enum.Font.GothamSemibold, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 41,
}, pill)
local function setOpen(v)
    main.Visible = v
    pillText.Text = v and "Hide OG HUB" or "Open OG HUB"
end
pill.MouseButton1Click:Connect(function() setOpen(not main.Visible) end)

-- keybinds: menu key + camlock key
track(UIS.InputBegan:Connect(function(i, gpe)
    if gpe then return end
    if i.KeyCode == Config.MenuKey then
        setOpen(not main.Visible)
    elseif i.KeyCode == Cam.Key then
        if camExecuted then setCam(not Cam.Enabled) end
    end
end))

selectTab("Combat")

-- UPDATES popup (shows once, the first time the hub opens)
do
    local UPDATE_ID = "v1.0-fix1"
    local UPDATE_FILE = "OG_HUB_updates.txt"
    local seen = false
    if isfile and readfile then
        pcall(function() seen = isfile(UPDATE_FILE) and readfile(UPDATE_FILE) == UPDATE_ID end)
    end
    if not seen then
        local shade = new("Frame", {
            Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.45,
            BorderSizePixel = 0, ZIndex = 60, Active = true,
        }, sg)
        local box = new("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, 330, 0, 230),
            BackgroundColor3 = Color3.fromRGB(22, 22, 26), BorderSizePixel = 0, ZIndex = 61,
        }, shade)
        corner(box, 10)
        stroke(box, THEME.ACCENT, 1.5)
        new("TextLabel", {
            BackgroundTransparency = 1, Position = UDim2.new(0, 0, 0, 12), Size = UDim2.new(1, 0, 0, 26),
            Font = Enum.Font.GothamBlack, TextSize = 18, TextColor3 = Color3.new(1, 1, 1), Text = "UPDATES", ZIndex = 62,
        }, box)
        new("TextLabel", {
            BackgroundTransparency = 1, Position = UDim2.new(0, 18, 0, 46), Size = UDim2.new(1, -36, 0, 110),
            Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = Color3.fromRGB(225, 225, 230), TextWrapped = true,
            TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, ZIndex = 62,
            Text = "- CAMLOCK TOGGLE CHANGED TO EXECUTION AND BUG FIXED\n\n- LOOP DASH DELAY FIXED",
        }, box)
        local ok = new("TextButton", {
            Position = UDim2.new(0, 18, 1, -52), Size = UDim2.new(1, -36, 0, 36), BackgroundColor3 = THEME.ACCENT,
            Text = "Got it", Font = Enum.Font.GothamBold, TextSize = 14, TextColor3 = Color3.fromRGB(15, 15, 18),
            AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 62,
        }, box)
        corner(ok, 8)
        ok.Activated:Connect(function()
            if writefile then pcall(function() writefile(UPDATE_FILE, UPDATE_ID) end) end
            shade:Destroy()
        end)
    end
end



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
