--// OG RIVALS | Creator: BLOXPLAYSROBLOX | discord.gg/7byT575DP
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local lp = Players.LocalPlayer
local cam = Workspace.CurrentCamera

local parent = (gethui and gethui()) or game:GetService("CoreGui")
pcall(function() if parent:FindFirstChild("OG_RIVALS") then parent.OG_RIVALS:Destroy() end end)

local S = {Mode="Player", Aimbot=false, Silent=false, Noclip=false, Fly=false, Wall=true, FOV=150, FlySpeed=60, Smooth=0.35}
local conns, destroyed = {}, false

--// target finding
local function alive(p)
    local c = p.Character
    local h = c and c:FindFirstChildOfClass("Humanoid")
    return c and h and h.Health > 0 and c:FindFirstChild("Head") and c:FindFirstChild("HumanoidRootPart")
end
local function visible(part)
    if not S.Wall then return true end
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Exclude
    rp.FilterDescendantsInstances = {lp.Character, part.Parent}
    return Workspace:Raycast(cam.CFrame.Position, part.Position - cam.CFrame.Position, rp) == nil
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
local function getTarget()
    local best, bd = nil, S.FOV
    local mp = UIS:GetMouseLocation()
    local function try(head)
        local v, on = cam:WorldToViewportPoint(head.Position)
        if on then
            local d = (Vector2.new(v.X, v.Y) - mp).Magnitude
            if d < bd and visible(head) then best, bd = head, d end
        end
    end
    if S.Mode == "Dummy" then
        for _, e in ipairs(getDummies()) do
            if e.h.Health > 0 and e.head.Parent then try(e.head) end
        end
    else
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= lp and alive(p) and not (p.Team and lp.Team and p.Team == lp.Team) then
                try(p.Character.Head)
            end
        end
    end
    return best
end

--// FOV circle
local circle
pcall(function()
    circle = Drawing.new("Circle")
    circle.Thickness, circle.NumSides, circle.Color, circle.Filled = 1, 64, Color3.fromRGB(255,255,255), false
end)

--// aimbot (hold right mouse)
table.insert(conns, RunService.RenderStepped:Connect(function()
    cam = Workspace.CurrentCamera
    if circle then
        circle.Visible = (S.Aimbot or S.Silent)
        circle.Radius = S.FOV
        circle.Position = UIS:GetMouseLocation()
    end
    if S.Aimbot and UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        local t = getTarget()
        if t then
            cam.CFrame = cam.CFrame:Lerp(CFrame.lookAt(cam.CFrame.Position, t.Position), S.Smooth)
        end
    end
end))

--// silent aim (redirects raycasts; game specific, may need tweaking)
local silentTarget
table.insert(conns, RunService.Heartbeat:Connect(function()
    silentTarget = S.Silent and getTarget() or nil
end))
pcall(function()
    local old
    old = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
        local m = getnamecallmethod()
        if not destroyed and silentTarget and not checkcaller() and self == Workspace then
            local a = {...}
            if m == "Raycast" and typeof(a[1]) == "Vector3" and typeof(a[2]) == "Vector3" then
                a[2] = (silentTarget.Position - a[1]).Unit * a[2].Magnitude
                return old(self, unpack(a))
            elseif (m == "FindPartOnRay" or m == "FindPartOnRayWithIgnoreList") and typeof(a[1]) == "Ray" then
                local r = a[1]
                a[1] = Ray.new(r.Origin, (silentTarget.Position - r.Origin).Unit * r.Direction.Magnitude)
                return old(self, unpack(a))
            end
        end
        return old(self, ...)
    end))
end)

--// noclip
table.insert(conns, RunService.Stepped:Connect(function()
    if S.Noclip and lp.Character then
        for _, v in ipairs(lp.Character:GetDescendants()) do
            if v:IsA("BasePart") then v.CanCollide = false end
        end
    end
end))

--// fly
local bv, bg
local function stopFly()
    if bv then bv:Destroy() bv = nil end
    if bg then bg:Destroy() bg = nil end
    local h = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
    if h then h.PlatformStand = false end
end
table.insert(conns, RunService.RenderStepped:Connect(function()
    local c = lp.Character
    local root = c and c:FindFirstChild("HumanoidRootPart")
    local h = c and c:FindFirstChildOfClass("Humanoid")
    if not (S.Fly and root and h) then
        if bv then stopFly() end
        return
    end
    if not bv then
        bv = Instance.new("BodyVelocity") bv.MaxForce = Vector3.new(1e9,1e9,1e9) bv.Velocity = Vector3.zero bv.Parent = root
        bg = Instance.new("BodyGyro") bg.MaxTorque = Vector3.new(1e9,1e9,1e9) bg.P = 9e4 bg.Parent = root
    end
    h.PlatformStand = true
    local d = Vector3.zero
    if UIS:IsKeyDown(Enum.KeyCode.W) then d += cam.CFrame.LookVector end
    if UIS:IsKeyDown(Enum.KeyCode.S) then d -= cam.CFrame.LookVector end
    if UIS:IsKeyDown(Enum.KeyCode.A) then d -= cam.CFrame.RightVector end
    if UIS:IsKeyDown(Enum.KeyCode.D) then d += cam.CFrame.RightVector end
    if UIS:IsKeyDown(Enum.KeyCode.Space) then d += Vector3.yAxis end
    if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then d -= Vector3.yAxis end
    -- mobile: use the joystick direction
    if d.Magnitude == 0 and h.MoveDirection.Magnitude > 0 then
        d = cam.CFrame.LookVector * h.MoveDirection:Dot(Vector3.new(cam.CFrame.LookVector.X,0,cam.CFrame.LookVector.Z).Unit)
            + cam.CFrame.RightVector * h.MoveDirection:Dot(Vector3.new(cam.CFrame.RightVector.X,0,cam.CFrame.RightVector.Z).Unit)
    end
    bv.Velocity = d.Magnitude > 0 and d.Unit * S.FlySpeed or Vector3.zero
    bg.CFrame = cam.CFrame
end))

--// UI
local gui = Instance.new("ScreenGui")
gui.Name, gui.ResetOnSpawn, gui.DisplayOrder = "OG_RIVALS", false, 999
gui.Parent = parent

local function corner(o, r) local c = Instance.new("UICorner") c.CornerRadius = UDim.new(0, r or 8) c.Parent = o end
local function drag(handle, target)
    local dragging, start, orig
    handle.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging, start, orig = true, i.Position, target.Position
            i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then dragging = false end end)
        end
    end)
    UIS.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            local d = i.Position - start
            target.Position = UDim2.new(orig.X.Scale, orig.X.Offset + d.X, orig.Y.Scale, orig.Y.Offset + d.Y)
        end
    end)
end

local toggleBtn = Instance.new("TextButton")
toggleBtn.Size, toggleBtn.Position = UDim2.fromOffset(46, 46), UDim2.new(0, 12, 0.5, -23)
toggleBtn.BackgroundColor3, toggleBtn.Text = Color3.fromRGB(20,20,28), "OG"
toggleBtn.TextColor3, toggleBtn.Font, toggleBtn.TextSize = Color3.fromRGB(255,255,255), Enum.Font.GothamBold, 16
toggleBtn.Parent = gui
corner(toggleBtn, 23)
local st = Instance.new("UIStroke") st.Color = Color3.fromRGB(120,90,255) st.Thickness = 2 st.Parent = toggleBtn
drag(toggleBtn, toggleBtn)

local panel = Instance.new("Frame")
panel.Size, panel.Position = UDim2.fromOffset(230, 0), UDim2.new(0, 70, 0.5, -170)
panel.AutomaticSize = Enum.AutomaticSize.Y
panel.BackgroundColor3 = Color3.fromRGB(20,20,28)
panel.Parent = gui
corner(panel, 10)
local ps = Instance.new("UIStroke") ps.Color = Color3.fromRGB(120,90,255) ps.Thickness = 1.5 ps.Parent = panel
local lay = Instance.new("UIListLayout") lay.Padding = UDim.new(0, 6) lay.HorizontalAlignment = Enum.HorizontalAlignment.Center lay.Parent = panel
local pad = Instance.new("UIPadding") pad.PaddingTop, pad.PaddingBottom = UDim.new(0,8), UDim.new(0,8) pad.Parent = panel

local title = Instance.new("TextLabel")
title.Size, title.BackgroundTransparency, title.Text = UDim2.new(1,0,0,22), 1, "OG RIVALS"
title.TextColor3, title.Font, title.TextSize = Color3.fromRGB(255,255,255), Enum.Font.GothamBold, 16
title.Parent = panel
drag(title, panel)

toggleBtn.MouseButton1Click:Connect(function() panel.Visible = not panel.Visible end)

local function button(text, cb)
    local b = Instance.new("TextButton")
    b.Size, b.BackgroundColor3, b.Text = UDim2.new(1,-16,0,30), Color3.fromRGB(38,38,52), text
    b.TextColor3, b.Font, b.TextSize = Color3.fromRGB(255,255,255), Enum.Font.GothamMedium, 13
    b.Parent = panel
    corner(b, 6)
    b.MouseButton1Click:Connect(function() cb(b) end)
    return b
end
local function switch(name, key, after)
    local function paint(b)
        b.Text = name .. ": " .. (S[key] and "ON" or "OFF")
        b.BackgroundColor3 = S[key] and Color3.fromRGB(70,200,110) or Color3.fromRGB(38,38,52)
    end
    local b = button("", function(b) S[key] = not S[key] paint(b) if after then after(S[key]) end end)
    paint(b)
end
local function cycle(name, key, opts, fmt)
    local i = 1
    for n, v in ipairs(opts) do if v == S[key] then i = n end end
    local b = button("", function(b) i = i % #opts + 1 S[key] = opts[i] b.Text = name .. ": " .. fmt(opts[i]) end)
    b.Text = name .. ": " .. fmt(S[key])
end

button("Switch: Player", function(b) S.Mode = S.Mode == "Player" and "Dummy" or "Player" b.Text = "Switch: " .. S.Mode end)
switch("Aimbot (hold RMB)", "Aimbot")
switch("Silent Aim", "Silent")
switch("Wall Check", "Wall")
switch("Noclip", "Noclip")
switch("Fly", "Fly", function(on) if not on then stopFly() end end)
cycle("Aim FOV", "FOV", {80, 150, 250, 400}, tostring)
cycle("Fly Speed", "FlySpeed", {40, 60, 100, 160}, tostring)

button("Unlock All (NOKS)", function(b)
    b.Text = "Loading..."
    task.spawn(function()
        local ok, err = pcall(function() loadstring(game:HttpGet("http://pastefy.app/hr6aouJe/raw"))() end)
        b.Text = ok and "Unlock All: Ran" or "Unlock All: Failed"
        if not ok then warn("[OG RIVALS] " .. tostring(err)) end
    end)
end)
button("Copy Discord", function(b)
    if setclipboard then setclipboard("https://discord.gg/7byT575DP") b.Text = "Copied!" else b.Text = "No clipboard" end
    task.delay(1.5, function() b.Text = "Copy Discord" end)
end)
button("Destroy GUI", function()
    destroyed = true
    for _, c in ipairs(conns) do c:Disconnect() end
    stopFly()
    if circle then circle:Remove() end
    gui:Destroy()
end)

local credit = Instance.new("TextLabel")
credit.Size, credit.BackgroundTransparency, credit.Text = UDim2.new(1,0,0,18), 1, "Creator: BLOXPLAYSROBLOX"
credit.TextColor3, credit.Font, credit.TextSize = Color3.fromRGB(170,170,190), Enum.Font.Gotham, 12
credit.Parent = panel
