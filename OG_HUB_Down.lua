--// OG HUB : "script down" screen (replace the hub file with this when you need to take it down)
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")

local DISCORD = "https://discord.gg/wdEKQjTMv"

local parentGui = (gethui and gethui()) or CoreGui
pcall(function()
    for _, g in ipairs(parentGui:GetChildren()) do
        if g.Name == "OG_HUB_Down" then g:Destroy() end
    end
end)

local sg = Instance.new("ScreenGui")
sg.Name = "OG_HUB_Down"
sg.ResetOnSpawn = false
sg.IgnoreGuiInset = true
sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
sg.DisplayOrder = 100
sg.Parent = parentGui

local function corner(o, r) local c = Instance.new("UICorner") c.CornerRadius = UDim.new(0, r) c.Parent = o end
local function stroke(o, col, th) local s = Instance.new("UIStroke") s.Color = col s.Thickness = th s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border s.Parent = o return s end

local main = Instance.new("Frame")
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.Position = UDim2.new(0.5, 0, 0.5, 0)
main.Size = UDim2.new(0, 300, 0, 190)
main.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
main.BorderSizePixel = 0
main.Parent = sg
corner(main, 10)
stroke(main, Color3.fromRGB(235, 235, 235), 1.5)

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Position = UDim2.new(0, 0, 0, 14)
title.Size = UDim2.new(1, 0, 0, 24)
title.Font = Enum.Font.GothamBlack
title.TextSize = 16
title.TextColor3 = Color3.new(1, 1, 1)
title.Text = "OG HUB"
title.Parent = main

local msg = Instance.new("TextLabel")
msg.BackgroundTransparency = 1
msg.Position = UDim2.new(0, 16, 0, 44)
msg.Size = UDim2.new(1, -32, 0, 50)
msg.Font = Enum.Font.GothamBold
msg.TextSize = 13
msg.TextWrapped = true
msg.TextColor3 = Color3.fromRGB(210, 210, 210)
msg.Text = "Script down for maintenance.\nJoin the Discord for updates."
msg.Parent = main

local function makeBtn(text, y, fill, textCol)
    local b = Instance.new("TextButton")
    b.Position = UDim2.new(0, 16, 0, y)
    b.Size = UDim2.new(1, -32, 0, 32)
    b.BackgroundColor3 = fill
    b.AutoButtonColor = false
    b.Text = text
    b.Font = Enum.Font.GothamBold
    b.TextSize = 13
    b.TextColor3 = textCol
    b.BorderSizePixel = 0
    b.Parent = main
    corner(b, 6)
    stroke(b, Color3.fromRGB(235, 235, 235), 1)
    return b
end

local discordBtn = makeBtn("Join Discord", 104, Color3.fromRGB(235, 235, 235), Color3.fromRGB(10, 10, 10))
local destroyBtn = makeBtn("Destroy", 144, Color3.fromRGB(22, 22, 22), Color3.new(1, 1, 1))

discordBtn.Activated:Connect(function()
    local ok = pcall(function() setclipboard(DISCORD) end)
    discordBtn.Text = ok and "Link copied!" or DISCORD
    task.delay(2, function()
        if discordBtn and discordBtn.Parent then discordBtn.Text = "Join Discord" end
    end)
end)

destroyBtn.Activated:Connect(function()
    sg:Destroy()
end)
