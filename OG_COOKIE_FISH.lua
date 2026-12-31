-- Cookie Fish
-- Creator: BLOXPLAYSROBLOX
-- Discord: https://discord.gg/7byT575DP
if _G.OGCookieFishStop then pcall(_G.OGCookieFishStop) end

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
    local tries = 0
    local showing = false
    local function nicetry()
        if showing or done then return end
        showing = true
        tries = tries + 1
        local first = (tries == 1) -- picture only shows the first time
        local bgf = Instance.new("Frame", g)
        bgf.Size = UDim2.new(1, 0, 1, 0)
        bgf.BackgroundColor3 = Color3.new(1, 1, 1)
        bgf.BorderSizePixel = 0
        bgf.ZIndex = 50
        local img = Instance.new("ImageLabel", bgf)
        img.Visible = first
        img.Size = UDim2.new(1, 0, 1, 0)
        img.BackgroundTransparency = 1
        img.Image = "rbxassetid://126706022107125"
        img.ScaleType = Enum.ScaleType.Fit
        img.ZIndex = 51
        -- if that ID is a Decal asset, pull the real image out of it
        if first then task.spawn(function()
            local ok, objs = pcall(function() return game:GetObjects("rbxassetid://126706022107125") end)
            if ok and objs and objs[1] then
                local o = objs[1]
                local tex
                if o:IsA("Decal") or o:IsA("Texture") then tex = o.Texture
                else
                    local d = o:FindFirstChildWhichIsA("Decal", true) or o:FindFirstChildWhichIsA("Texture", true)
                    if d then tex = d.Texture end
                end
                if tex and tex ~= "" and img.Parent then img.Image = tex end
            end
        end) end
        local txt = Instance.new("TextLabel", bgf)
        txt.Size = first and UDim2.new(1, 0, 0.16, 0) or UDim2.new(1, 0, 0.2, 0)
        txt.Position = first and UDim2.new(0, 0, 0.02, 0) or UDim2.new(0, 0, 0.4, 0)
        txt.BackgroundTransparency = 1
        txt.Text = first and "huh nice try, you ain't getting past" or "bro.. really?"
        txt.Font = Enum.Font.GothamBold
        txt.TextScaled = true
        txt.TextColor3 = Color3.new(0, 0, 0)
        txt.TextStrokeColor3 = Color3.new(1, 1, 1)
        txt.TextStrokeTransparency = 0
        txt.ZIndex = 52
        task.delay(first and 3 or 2, function()
            pcall(function() bgf:Destroy() end)
            showing = false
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

-- Step 2: 2 step verification
do
    local ANSWER = 10
    local g = Instance.new("ScreenGui")
    g.Name = "SupaVerify"
    g.ResetOnSpawn = false
    g.DisplayOrder = 10000
    g.IgnoreGuiInset = true
    if not pcall(function() g.Parent = (gethui and gethui()) or game:GetService("CoreGui") end) or not g.Parent then
        g.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
    end

    local f = Instance.new("Frame", g)
    f.Size = UDim2.new(0, 270, 0, 170)
    f.Position = UDim2.new(0.5, -135, 0.5, -85)
    f.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    f.BorderSizePixel = 0
    Instance.new("UICorner", f)
    local st = Instance.new("UIStroke", f)
    st.Thickness = 2
    st.Color = Color3.fromRGB(60, 60, 60)

    local ttl = Instance.new("TextLabel", f)
    ttl.Size = UDim2.new(1, 0, 0, 28)
    ttl.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    ttl.Text = "2 STEP VERIFICATION"
    ttl.Font = Enum.Font.Michroma
    ttl.TextSize = 11
    ttl.TextColor3 = Color3.new(1, 1, 1)
    Instance.new("UICorner", ttl)

    local q = Instance.new("TextLabel", f)
    q.Size = UDim2.new(0.9, 0, 0, 50)
    q.Position = UDim2.new(0.05, 0, 0, 34)
    q.BackgroundTransparency = 1
    q.TextWrapped = true
    q.Text = "How many vids I have ever uploaded?\n(Not including cookie farm)"
    q.Font = Enum.Font.SourceSansBold
    q.TextSize = 15
    q.TextColor3 = Color3.new(1, 1, 1)
    q.Size = UDim2.new(0.9, 0, 0, 40)

    local small = Instance.new("TextLabel", f)
    small.Size = UDim2.new(0.9, 0, 0, 14)
    small.Position = UDim2.new(0.05, 0, 0, 74)
    small.BackgroundTransparency = 1
    small.Text = "also not including future vids"
    small.Font = Enum.Font.SourceSans
    small.TextSize = 11
    small.TextColor3 = Color3.fromRGB(150, 150, 150)

    local box = Instance.new("TextBox", f)
    box.Size = UDim2.new(0.9, 0, 0, 30)
    box.Position = UDim2.new(0.05, 0, 0, 92)
    box.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    box.PlaceholderText = "Enter a number"
    box.PlaceholderColor3 = Color3.fromRGB(130, 130, 130)
    box.Text = ""
    box.ClearTextOnFocus = false
    box.Font = Enum.Font.SourceSansBold
    box.TextSize = 14
    box.TextColor3 = Color3.new(1, 1, 1)
    Instance.new("UICorner", box)

    local cont = Instance.new("TextButton", f)
    cont.Size = UDim2.new(0.9, 0, 0, 28)
    cont.Position = UDim2.new(0.05, 0, 0, 132)
    cont.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    cont.Text = "Continue"
    cont.Font = Enum.Font.SourceSansBold
    cont.TextSize = 13
    cont.TextColor3 = Color3.new(0, 1, 0)
    Instance.new("UICorner", cont)

    local passed, busy = false, false
    cont.MouseButton1Click:Connect(function()
        if busy or passed then return end
        local n = tonumber((box.Text:gsub("%s", "")))
        if n and n == ANSWER then
            passed = true
            pcall(function() g:Destroy() end)
            return
        end
        busy = true
        local bgf = Instance.new("Frame", g)
        bgf.Size = UDim2.new(1, 0, 1, 0)
        bgf.BackgroundColor3 = Color3.new(1, 1, 1)
        bgf.BorderSizePixel = 0
        bgf.ZIndex = 50
        local txt = Instance.new("TextLabel", bgf)
        txt.Size = UDim2.new(1, 0, 0.2, 0)
        txt.Position = UDim2.new(0, 0, 0.4, 0)
        txt.BackgroundTransparency = 1
        txt.Text = "bro.. really?"
        txt.Font = Enum.Font.GothamBold
        txt.TextScaled = true
        txt.TextColor3 = Color3.new(0, 0, 0)
        txt.ZIndex = 51
        task.delay(2, function()
            pcall(function() bgf:Destroy() end)
            busy = false
        end)
    end)

    while not passed do task.wait(0.1) end
end

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

local DISCORD = "https://discord.gg/7byT575DP"
local CREATOR = "BLOXPLAYSROBLOX"

-- open source TSB auto fisher (telemetry line removed)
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

local fishOn = false
local stealth = "Underground" -- "Off", "Shore" or "Underground"

local function stopFish()
    pcall(function()
        if _G.TSBAutoFish and _G.TSBAutoFish.Stop then _G.TSBAutoFish.Stop() end
    end)
    if _G.__TSBAutoFisherCleanup then pcall(_G.__TSBAutoFisherCleanup) end
end

local function startFish()
    if not ReplicatedStorage:FindFirstChild("Fishing") then
        warn("[Cookie Fish] Fishing isn't available in this server right now")
        return false
    end
    local code = string.gsub(FISH_SRC, 'StealthMode = "Underground"', 'StealthMode = "' .. stealth .. '"', 1)
    local fn, err = loadstring(code)
    if not fn then
        warn("[Cookie Fish] compile error: " .. tostring(err))
        return false
    end
    task.spawn(function()
        local ok, e = pcall(fn)
        if not ok then warn("[Cookie Fish] error: " .. tostring(e)) end
    end)
    return true
end

-- GUI
local old = (gethui and gethui()) or game:GetService("CoreGui")
pcall(function() local o = old:FindFirstChild("CookieFish_UI") if o then o:Destroy() end end)
local gui = Instance.new("ScreenGui")
gui.Name = "CookieFish_UI"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.DisplayOrder = 9999
if not pcall(function() gui.Parent = (gethui and gethui()) or game:GetService("CoreGui") end) or not gui.Parent then
    gui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

local MAIN_H = 172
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
title.Size = UDim2.new(1, -30, 1, 0)
title.Text = "AUTO FISH COOKIES"
title.Font = Enum.Font.Michroma
title.TextSize = 11
title.BackgroundTransparency = 1
title.TextColor3 = Color3.new(1, 1, 1)

local minimize = Instance.new("TextButton", header)
minimize.Size = UDim2.new(0, 22, 0, 22)
minimize.Position = UDim2.new(1, -24, 0, 1)
minimize.Text = "-"
minimize.TextColor3 = Color3.new(1, 1, 1)
minimize.BackgroundTransparency = 1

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

local statusBtn = makeButton("STATUS: OFF", 30, Color3.new(1, 0, 0))
statusBtn.MouseButton1Click:Connect(function()
    if not fishOn then
        if not startFish() then
            statusBtn.Text = "NOT AVAILABLE"
            task.delay(1.2, function() statusBtn.Text = "STATUS: OFF" end)
            return
        end
        fishOn = true
    else
        stopFish()
        fishOn = false
    end
    statusBtn.Text = fishOn and "STATUS: ON" or "STATUS: OFF"
    statusBtn.TextColor3 = fishOn and Color3.new(0, 1, 0) or Color3.new(1, 0, 0)
end)

local posLabel = Instance.new("TextLabel", main)
posLabel.Size = UDim2.new(0.9, 0, 0, 12)
posLabel.Position = UDim2.new(0.05, 0, 0, 58)
posLabel.BackgroundTransparency = 1
posLabel.Text = "Position"
posLabel.TextXAlignment = Enum.TextXAlignment.Left
posLabel.Font = Enum.Font.SourceSansBold
posLabel.TextSize = 10
posLabel.TextColor3 = Color3.fromRGB(150, 150, 150)

local names = {"Off", "Shore", "Underground"}
local posBtns = {}
local function paintPos()
    for i, b in ipairs(posBtns) do
        local on = (stealth == names[i])
        b.BackgroundColor3 = on and Color3.fromRGB(236, 236, 240) or Color3.fromRGB(30, 30, 30)
        b.TextColor3 = on and Color3.fromRGB(20, 20, 20) or Color3.new(1, 1, 1)
    end
end
for i, n in ipairs(names) do
    local b = Instance.new("TextButton", main)
    b.Size = UDim2.new(i == 3 and 0.4 or 0.2, i == 3 and -4 or -4, 0, 22)
    b.Position = UDim2.new(i == 1 and 0.05 or (i == 2 and 0.25 or 0.45), 0, 0, 72)
    b.Text = n
    b.Font = Enum.Font.SourceSansBold
    b.TextSize = 11
    b.AutoButtonColor = false
    Instance.new("UICorner", b)
    b.MouseButton1Click:Connect(function()
        stealth = n
        paintPos()
        if fishOn then
            stopFish()
            task.wait(0.2)
            startFish()
        end
    end)
    posBtns[i] = b
end
paintPos()

local discordBtn = makeButton("Copy Discord", 100)
discordBtn.MouseButton1Click:Connect(function()
    local ok = pcall(function() setclipboard(DISCORD) end)
    discordBtn.Text = ok and "Copied!" or "Link in console"
    if not ok then print(DISCORD) end
    task.delay(1.2, function() discordBtn.Text = "Copy Discord" end)
end)

local destroyBtn = makeButton("Destroy GUI", 128, Color3.new(1, 0, 0))

local credit = Instance.new("TextLabel", main)
credit.Size = UDim2.new(1, 0, 0, 14)
credit.Position = UDim2.new(0, 0, 0, 156)
credit.Text = "Creator: " .. CREATOR
credit.TextColor3 = Color3.fromRGB(150, 150, 150)
credit.BackgroundTransparency = 1
credit.TextSize = 10
credit.Font = Enum.Font.SourceSansBold

local bodyItems = {statusBtn, posLabel, discordBtn, destroyBtn, credit}
for _, b in ipairs(posBtns) do table.insert(bodyItems, b) end
local minimized = false
minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    for _, o in ipairs(bodyItems) do o.Visible = not minimized end
    main.Size = minimized and UDim2.new(0, 200, 0, 25) or UDim2.new(0, 200, 0, MAIN_H)
    minimize.Text = minimized and "+" or "-"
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
local dragConn = UserInputService.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
        if dragToggle then
            local d = input.Position - dragStart
            main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end
end)
local keyConn = UserInputService.InputBegan:Connect(function(i, gpe)
    if not gpe and i.KeyCode == Enum.KeyCode.L then main.Visible = not main.Visible end
end)

local function stopAll()
    if fishOn then stopFish() fishOn = false end
    pcall(function() dragConn:Disconnect() end)
    pcall(function() keyConn:Disconnect() end)
    pcall(function() gui:Destroy() end)
    _G.OGCookieFishStop = nil
end
_G.OGCookieFishStop = stopAll
destroyBtn.MouseButton1Click:Connect(stopAll)
