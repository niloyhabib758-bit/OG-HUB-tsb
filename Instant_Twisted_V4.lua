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
    MenuKey = Enum.KeyCode.L
}

--// ================= SCRIPT SLOTS =================
--// Paste your scripts between the [[ ]] brackets later.
--// Leave empty and the button will show "NO SCRIPT SET".
local Scripts = {
    NoCDDash = [[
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
    ]],
    -- Loads the full Combat GUI from its raw ScriptBlox link when you click the button
    CombatGUI = [[
https://scriptblox.com/raw/The-Strongest-Battlegrounds-Combat-Gui-72274
    ]],
    SupaScript = [[
loadstring(game:HttpGet("https://raw.githubusercontent.com/Miasmascreeps/Scripts/refs/heads/main/TSB/Reuploaded/ByOther/Merebennie/SupaV2.lua"))()
    ]],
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

--// KHỞI TẠO GUI (GIỮ STYLE CŨ, BỎ RAINBOW, FIX DRAG)
local MAIN_H = 160
local sg = Instance.new("ScreenGui", player.PlayerGui); sg.Name = "Twisted_V4_Final"; sg.ResetOnSpawn = false
local main = Instance.new("Frame", sg); main.Size = UDim2.new(0, 200, 0, MAIN_H); main.Position = UDim2.new(0.5, -100, 0.3, 0); main.BackgroundColor3 = Color3.fromRGB(15, 15, 15); main.BorderSizePixel = 0; Instance.new("UICorner", main)
local mStroke = Instance.new("UIStroke", main); mStroke.Thickness = 2; mStroke.Color = Color3.fromRGB(60, 60, 60)

local header = Instance.new("Frame", main); header.Size = UDim2.new(1, 0, 0, 25); header.BackgroundColor3 = Color3.fromRGB(25, 25, 25); Instance.new("UICorner", header)
local title = Instance.new("TextLabel", header); title.Size = UDim2.new(1, -55, 1, 0); title.Text = "INSTANT Twisted"; title.Font = Enum.Font.Michroma; title.TextSize = 12; title.BackgroundTransparency = 1; title.TextColor3 = Color3.new(1,1,1)

--// SETTINGS BUTTON: now sits right next to the minimize button
local arrowBtn = Instance.new("TextButton", header); arrowBtn.Size = UDim2.new(0, 22, 0, 22); arrowBtn.Position = UDim2.new(1, -48, 0, 1); arrowBtn.Text = ">"; arrowBtn.BackgroundTransparency = 1; arrowBtn.TextColor3 = Color3.new(1,1,1)

local settingsFrame = Instance.new("Frame", main); settingsFrame.Size = UDim2.new(0, 150, 0, 240); settingsFrame.Position = UDim2.new(1, 10, 0, 0); settingsFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15); settingsFrame.Visible = false; Instance.new("UICorner", settingsFrame)
local sStroke = Instance.new("UIStroke", settingsFrame); sStroke.Thickness = 2; sStroke.Color = Color3.fromRGB(60, 60, 60)

local function createSetting(txt, confKey, pos)
    local l = Instance.new("TextLabel", settingsFrame); l.Size = UDim2.new(0.5, 0, 0, 20); l.Position = UDim2.new(0.05, 0, pos, 0); l.Text = txt; l.BackgroundTransparency = 1; l.TextXAlignment = 0; l.TextSize = 9; l.Font = Enum.Font.SourceSansBold; l.TextColor3 = Color3.new(1,1,1)
    local b = Instance.new("TextBox", settingsFrame); b.Size = UDim2.new(0.35, 0, 0, 15); b.Position = UDim2.new(0.55, 0, pos + 0.01, 0); b.Text = tostring(Config[confKey]); b.BackgroundColor3 = Color3.fromRGB(30, 30, 30); b.TextSize = 10; b.TextColor3 = Color3.new(1,1,1); Instance.new("UICorner", b)
    b.FocusLost:Connect(function() local v = tonumber(b.Text) if v then Config[confKey] = v b.Text = tostring(v) end end)
end

createSetting("Delay Dash:", "Delay", 0.05); createSetting("Back Dist:", "TweenBackDist", 0.15); createSetting("R1 Angle:", "Angle1", 0.25); createSetting("L1 Angle:", "Angle2", 0.35); createSetting("R2 Angle:", "Angle3", 0.45); createSetting("L2 Angle:", "Angle4", 0.55); createSetting("Twist Spd:", "TwistDelay", 0.65); createSetting("Aim Range:", "AimRange", 0.75)

arrowBtn.MouseButton1Click:Connect(function() settingsFrame.Visible = not settingsFrame.Visible arrowBtn.Text = settingsFrame.Visible and "<" or ">" end)

--// BUTTONS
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

local coreBtn = makeButton("STATUS: ON", 30, Color3.new(0, 1, 0))
coreBtn.MouseButton1Click:Connect(function() Config.Enabled = not Config.Enabled coreBtn.Text = Config.Enabled and "STATUS: ON" or "STATUS: OFF" coreBtn.TextColor3 = Config.Enabled and Color3.new(0,1,0) or Color3.new(1,0,0) end)

local noCdBtn = makeButton("No CD Dash", 58)
local combatBtn = makeButton("Combat GUI", 86)
local supaBtn = makeButton("Supa Script", 114)

local function bindScriptButton(btn, label, key)
    local running = false
    btn.MouseButton1Click:Connect(function()
        if running then return end
        local src = Scripts[key]
        if not src or src:match("^%s*$") then
            btn.Text = "NO SCRIPT SET"
            btn.TextColor3 = Color3.new(1, 0.6, 0)
            task.delay(1.2, function() btn.Text = label btn.TextColor3 = Color3.new(1, 1, 1) end)
            return
        end
        running = true
        -- If the slot is just a link, turn it into a loadstring automatically
        local trimmed = src:match("^%s*(.-)%s*$")
        if trimmed:match("^https?://") and not trimmed:find("%s") then
            src = 'loadstring(game:HttpGet("' .. trimmed .. '"))()'
        end
        local fn, err = loadstring(src)
        if not fn then
            warn("[" .. label .. "] compile error: " .. tostring(err))
            btn.Text = "ERROR"
            btn.TextColor3 = Color3.new(1, 0, 0)
            task.delay(1.2, function() btn.Text = label btn.TextColor3 = Color3.new(1, 1, 1) running = false end)
            return
        end
        local ok, runErr = pcall(fn)
        if ok then
            btn.Text = label .. " ✓"
            btn.TextColor3 = Color3.new(0, 1, 0)
        else
            warn("[" .. label .. "] runtime error: " .. tostring(runErr))
            btn.Text = "ERROR"
            btn.TextColor3 = Color3.new(1, 0, 0)
            task.delay(1.2, function() btn.Text = label btn.TextColor3 = Color3.new(1, 1, 1) running = false end)
        end
    end)
end

bindScriptButton(noCdBtn, "No CD Dash", "NoCDDash")
bindScriptButton(combatBtn, "Combat GUI", "CombatGUI")
bindScriptButton(supaBtn, "Supa Script", "SupaScript")

local minusBtn = Instance.new("TextButton", main); minusBtn.Size = UDim2.new(0, 20, 0, 20); minusBtn.Position = UDim2.new(1, -22, 1, -22); minusBtn.Text = "-"; minusBtn.BackgroundTransparency = 1; minusBtn.TextColor3 = Color3.new(1,1,1)
local dBtn = Instance.new("TextButton", sg); dBtn.Size = UDim2.new(0, 100, 0, 25); dBtn.Visible = false; dBtn.Text = "Destroy GUI"; dBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30); dBtn.TextColor3 = Color3.new(1,0,0); Instance.new("UICorner", dBtn); Instance.new("UIStroke", dBtn).Color = Color3.new(1,0,0)
local credit = Instance.new("TextLabel", main)
credit.Size = UDim2.new(1, -24, 0, 15)
credit.Position = UDim2.new(0, 0, 1, -17)
credit.Text = "Creator: bloxplays"
credit.TextColor3 = Color3.fromRGB(150,150,150)
credit.BackgroundTransparency = 1
credit.TextSize = 10

local minimize = Instance.new("TextButton", header)
minimize.Size = UDim2.new(0, 22, 0, 22)
minimize.Position = UDim2.new(1, -24, 0, 1)
minimize.Text = "-"
minimize.TextColor3 = Color3.new(1,1,1)
minimize.BackgroundTransparency = 1

local minimized = false
minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    coreBtn.Visible = not minimized
    noCdBtn.Visible = not minimized
    combatBtn.Visible = not minimized
    supaBtn.Visible = not minimized
    credit.Visible = not minimized
    minusBtn.Visible = not minimized
    main.Size = minimized and UDim2.new(0,200,0,25) or UDim2.new(0,200,0,MAIN_H)
    minimize.Text = minimized and "+" or "-"
end)
minusBtn.MouseButton1Click:Connect(function() dBtn.Visible = not dBtn.Visible dBtn.Position = UDim2.new(0, main.AbsolutePosition.X + 50, 0, main.AbsolutePosition.Y + MAIN_H + 5) end)

--// 2. HÀM DESTROY SCRIPT ĐẦY ĐỦ
dBtn.MouseButton1Click:Connect(function()
    for _, c in pairs(connections) do c:Disconnect() end
    setNoclip(false)
    sg:Destroy()
    script:Destroy() -- Xoá script khỏi bộ nhớ
end)

--// 3. FIX DRAG (HỖ TRỢ CẢ PC VÀ MOBILE)
local dragToggle, dragInput, dragStart, startPos
local function updateInput(input)
    local delta = input.Position - dragStart
    main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragToggle = true
        dragStart = input.Position
        startPos = main.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragToggle = false
            end
        end)
    end
end)

UIS.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

RunService.RenderStepped:Connect(function()
    if dragToggle and dragInput then
        updateInput(dragInput)
    end
end)

--// KEYBIND L ĐỂ ẨN/HIỆN
UIS.InputBegan:Connect(function(i, gpe)
    if not gpe and i.KeyCode == Config.MenuKey then
        main.Visible = not main.Visible
        if settingsFrame.Visible then settingsFrame.Visible = false arrowBtn.Text = ">" end
    end
end)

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
