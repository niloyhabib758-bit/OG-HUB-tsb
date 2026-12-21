--// OG HUB | Blox Fruits (auto farm + PvP)
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local VIM = game:GetService("VirtualInputManager")
local player = Players.LocalPlayer

local Config = {
    MenuKey = Enum.KeyCode.L,
    DiscordLink = "https://discord.gg/p4sksV45N",
    -- skill aim
    AimFOV = 150,
    AimRange = 400,
    AimPrediction = 0.1,
    -- auto moves
    MoveDelay = 1.2,
    MoveRange = 60,
}

local connections = {}
local function setNoclip() end -- (not used in this hub, kept so the shared window code works)


do
-- ===== Ather Hub core (functions reused) =====

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local Workspace = game:GetService("Workspace")


local plr = Players.LocalPlayer
local WS = Workspace


_G.SelectWeapon = "Melee"
_G.AutoFarm = false
_G.AutoNear = false
_G.AutoFarmFruits = false
_G.selectFruitFarm = "Farm Level Mastery No Quest"
_G.FarmBone = false
_G.AutoFarmMaterial = false
_G.AutoChestFarm = false
_G.AutoCollectBerry = false
_G.AutoBossFarm = false
_G.SelectBoss = ""
_G.SelectMaterial = ""
_G.BringMonster = true
_G.BringMob = true
_G.WalkWater = true
_G.CheckPoint = false
_G.AutoHaki = true
_G.AutoActiveRaceV3 = false
_G.AutoActiveRaceV4 = false
_G.InfiniteSoru = false
_G.SpinPosition = false
_G.DodgeNoCD = false
_G.InfiniteGeppo = false
_G.InfiniteJump = false
_G.StopTween = false
_G.FastAttack = true

_G.AutoItemsQuest = false
_G.AutoQuestSea = false
_G.AutoSecondSea = false
_G.AutoBossRaid = false
_G.AutoKillGreybeard = false
_G.AutoBuyHakiColors = false
_G.AutoHakiColors = false
_G.AutoGetArticless = false


AutoSaber = false
_G.Autopole = false
_G.Autosaw = false
_G.ChiefWarden = false
_G.Trident = false


_G.CheckQuestDragon = false
_G.SelectMobQuest = "Venomous Assailant"
_G.AutoDragonQuest = false
_G.AutoFarmMobQuest = false
_G.AutoTreeDestroyer = false


function UpdatePositions()
    if _G.BringMonster or _G.BringMob then
        if game.Players.LocalPlayer and game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            BringPos = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, -30, 0)
        end
    end
    if game.Players.LocalPlayer and game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        MPos = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, -30, 0)
        CFrameMon = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, -30, 0)
        PosMon = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, -30, 0)
    end
end


MMon = ""
Mon = ""
LevelQuest = 1
NameQuest = ""
NameMon = ""
CFrameQuest = CFrame.new(0, 0, 0)

StartBring = false
MonFarm = ""
MyLevel = 0




_G.KillShark = false
_G.KillPiranha = false
_G.KillFishCrew = false
_G.AutoMysticIsland = false
_G.TweenMGear = false
_G.AutoDooHee = false
MirageIslandESP = false
_G.MirageIslandESP = false


_G.SelectChip = "Flame"
_G.AutoBuyChip = false
_G.AutoStartRaid = false
_G.AutoFarmRaidNextIsland = false
_G.AutoGetFruitLowBeli = false


_G.AutoRandomFruit = false
_G.AutoStoreFruit = false
_G.AutoEatFruit = false
_G.SelectFruitEat = "Flame"
_G.AutoDropFruit = false
_G.SelectFruitDrop = "Flame"


World1 = game.PlaceId == 2753915549
World2 = game.PlaceId == 4442272183  
World3 = game.PlaceId == 7449423635


SkillZ = true
SkillX = false
SkillC = false
SkillV = false
SkillF = false
KillPercent = "25"


if game.PlaceId == 2753915549 then
    World1 = true
elseif game.PlaceId == 4442272183 then
    World2 = true
elseif game.PlaceId == 7449423635 then
    World3 = true
end
function AutoHaki()
    local player = game:GetService("Players").LocalPlayer
    local character = player.Character
    if character and not character:FindFirstChild("HasBuso") then
        local remote = game:GetService("ReplicatedStorage").Remotes.CommF_
        if remote then
            remote:InvokeServer("Buso") 
        end
    end
end

function EquipWeapon(ToolSe)
    if not _G.NotAutoEquip then
        if game.Players.LocalPlayer.Backpack:FindFirstChild(ToolSe) then
            Tool = game.Players.LocalPlayer.Backpack:FindFirstChild(ToolSe)
            wait(.1)
            game.Players.LocalPlayer.Character.Humanoid:EquipTool(Tool)
        end
    end
end

function Click()
    game:GetService("VirtualUser"):CaptureController()
    game:GetService("VirtualUser"):Button1Down(Vector2.new(1280, 672))
end

function StopTween(target)
    local plyr = game:GetService("Players").LocalPlayer
    local char = plyr.Character

    if not target then
        _G.StopTween = true
        wait(0.2)
        topos(char.HumanoidRootPart.CFrame)
        wait(0.2)
        if char.HumanoidRootPart:FindFirstChild("BodyClip") then
            char.HumanoidRootPart.BodyClip:Destroy()
        end
        if char:FindFirstChild("Block") then
            char.Block:Destroy()
        end
        _G.StopTween = false
        _G.Clip = false
    end

    if char:FindFirstChild("Highlight") then
        char.Highlight:Destroy()
    end
end

local isTeleporting = false

function WaitHRP(q0)
    if not q0 then return end
    return q0.Character:WaitForChild("HumanoidRootPart", 9)
end

function CheckNearestTeleporter(aI)
    local vcspos = aI.Position
    local minDist = math.huge
    local chosenTeleport = nil
    local y = game.PlaceId

    local TableLocations = {}

    if y == 2753915549 then
        TableLocations = {
            ["Sky3"] = Vector3.new(-7894, 5547, -380),
            ["Sky3Exit"] = Vector3.new(-4607, 874, -1667),
            ["UnderWater"] = Vector3.new(61163, 11, 1819),
            ["Underwater City"] = Vector3.new(61165.19140625, 0.18704631924629211, 1897.379150390625),
            ["Pirate Village"] = Vector3.new(-1242.4625244140625, 4.787059783935547, 3901.282958984375),
            ["UnderwaterExit"] = Vector3.new(4050, -1, -1814)
        }
    elseif y == 4442272183 then
        TableLocations = {
            ["Swan Mansion"] = Vector3.new(-390, 332, 673),
            ["Swan Room"] = Vector3.new(2285, 15, 905),
            ["Cursed Ship"] = Vector3.new(923, 126, 32852),
            ["Zombie Island"] = Vector3.new(-6509, 83, -133)
        }
    elseif y == 7449423635 then
        TableLocations = {
            ["Floating Turtle"] = Vector3.new(-12462, 375, -7552),
            ["Hydra Island"] = Vector3.new(5657.88623046875, 1013.0790405273438, -335.4996337890625),
            ["Mansion"] = Vector3.new(-12462, 375, -7552),
            ["Castle"] = Vector3.new(-5036, 315, -3179),
            ["Dimensional Shift"] = Vector3.new(-2097.3447265625, 4776.24462890625, -15013.4990234375),
            ["Beautiful Pirate"] = Vector3.new(5319, 23, -93),
            ["Beautiful Room"] = Vector3.new(5314.58203, 22.5364361, -125.942276, 1, 2.14762768e-08, -1.99111154e-13, -2.14762768e-08, 1, -3.0510602e-08, 1.98455903e-13, 3.0510602e-08, 1),
            ["Temple of Time"] = Vector3.new(28286, 14897, 103)
        }
    end

    for _, v in pairs(TableLocations) do
        local dist = (v - vcspos).Magnitude
        if dist < minDist then
            minDist = dist
            chosenTeleport = v
        end
    end

    local playerPos = game.Players.LocalPlayer.Character.HumanoidRootPart.Position
    if minDist <= (vcspos - playerPos).Magnitude then
        return chosenTeleport
    end
end

function requestEntrance(teleportPos)
    game.ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", teleportPos)
    local char = game.Players.LocalPlayer.Character.HumanoidRootPart
    char.CFrame = char.CFrame + Vector3.new(0, 50, 0)
    task.wait(0.5)
end

function topos(Pos)
    local plr = game.Players.LocalPlayer
    if plr.Character and plr.Character.Humanoid.Health > 0 and plr.Character:FindFirstChild("HumanoidRootPart") then
        local Distance = (Pos.Position - plr.Character.HumanoidRootPart.Position).Magnitude
        if not Pos then 
            return 
        end
        local nearestTeleport = CheckNearestTeleporter(Pos)
        if nearestTeleport then
            requestEntrance(nearestTeleport)
        end
        if not plr.Character:FindFirstChild("PartTele") then
            local PartTele = Instance.new("Part", plr.Character)
            PartTele.Size = Vector3.new(10,1,10)
            PartTele.Name = "PartTele"
            PartTele.Anchored = true
            PartTele.Transparency = 1
            PartTele.CanCollide = true
            PartTele.CFrame = WaitHRP(plr).CFrame 
            PartTele:GetPropertyChangedSignal("CFrame"):Connect(function()
                if not isTeleporting then return end
                task.wait()
                if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                    WaitHRP(plr).CFrame = PartTele.CFrame
                end
            end)
        end
        isTeleporting = true
        local Tween = game:GetService("TweenService"):Create(plr.Character.PartTele, TweenInfo.new(Distance / 360, Enum.EasingStyle.Linear), {CFrame = Pos})
        Tween:Play()
        Tween.Completed:Connect(function(status)
            if status == Enum.PlaybackState.Completed then
                if plr.Character:FindFirstChild("PartTele") then
                    plr.Character.PartTele:Destroy()
                end
                isTeleporting = false
            end
        end)
    end
end

function stopTeleport()
    isTeleporting = false
    local plr = game.Players.LocalPlayer
    if plr.Character:FindFirstChild("PartTele") then
        plr.Character.PartTele:Destroy()
    end
end

function TelePPlayer(P)
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = P
end

function TPB(CFgo)
    local tween_s = game:service"TweenService"
    local info = TweenInfo.new((game:GetService("Workspace").Boats.PirateBrigade.VehicleSeat.CFrame.Position - CFgo.Position).Magnitude/300, Enum.EasingStyle.Linear)
    tween = tween_s:Create(game:GetService("Workspace").Boats.PirateBrigade.VehicleSeat, info, {CFrame = CFgo})
    tween:Play()

    local tweenfunc = {}

    function tweenfunc:Stop()
        tween:Cancel()
    end

    return tweenfunc
end

function TPP(CFgo)
    if game.Players.LocalPlayer.Character:WaitForChild("Humanoid").Health <= 0 or not game:GetService("Players").LocalPlayer.Character:WaitForChild("Humanoid") then tween:Cancel() repeat wait() until game:GetService("Players").LocalPlayer.Character:WaitForChild("Humanoid") and game:GetService("Players").LocalPlayer.Character:WaitForChild("Humanoid").Health > 0 wait(7) return end
    local tween_s = game:service"TweenService"
    local info = TweenInfo.new((game:GetService("Players")["LocalPlayer"].Character.HumanoidRootPart.Position - CFgo.Position).Magnitude/325, Enum.EasingStyle.Linear)
    tween = tween_s:Create(game.Players.LocalPlayer.Character["HumanoidRootPart"], info, {CFrame = CFgo})
    tween:Play()

    local tweenfunc = {}

    function tweenfunc:Stop()
        tween:Cancel()
    end

    return tweenfunc
end
function BringMob(huh)
    if _G.BringMonster or _G.BringMob then
        if plr and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            BringPos = plr.Character.HumanoidRootPart.CFrame * CFrame.new(0, -30, 0)
        end
    end
    if plr and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
        MPos = plr.Character.HumanoidRootPart.CFrame * CFrame.new(0, -30, 0)
        CFrameMon = plr.Character.HumanoidRootPart.CFrame * CFrame.new(0, -30, 0)
        PosMon = plr.Character.HumanoidRootPart.CFrame * CFrame.new(0, -30, 0)
    end

    for i, v in pairs(WS.Enemies:GetChildren()) do
        if v.Name == huh 
        and v.Parent 
        and v:FindFirstChild("HumanoidRootPart") 
        and v:FindFirstChild("Humanoid") 
        and v.Humanoid.Health > 0 
        and (v.HumanoidRootPart.Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 350 
        then
            v.HumanoidRootPart.CFrame = BringPos
            v.Humanoid.JumpPower = 0
            v.Humanoid.WalkSpeed = 0
            v.HumanoidRootPart.Transparency = 1
            v.HumanoidRootPart.CanCollide = false
            if v:FindFirstChild("Head") then
                v.Head.CanCollide = false
            end
            if v.Humanoid:FindFirstChild("Animator") then
                v.Humanoid.Animator:Destroy()
            end
            if not v.HumanoidRootPart:FindFirstChild("Lock") then
                local lock = Instance.new("BodyVelocity")
                lock.Parent = v.HumanoidRootPart
                lock.Name = "Lock"
                lock.MaxForce = Vector3.new(100000, 100000, 100000)
                lock.Velocity = Vector3.new(0, 0, 0)
            end
            sethiddenproperty(plr, "SimulationRadius", math.huge)
            v.Humanoid:ChangeState(11)
        end
    end
end
do
    local Modules = ReplicatedStorage:WaitForChild("Modules")
    local Net = Modules:WaitForChild("Net")
    local RegisterAttack = Net:WaitForChild("RE/RegisterAttack")
    local RegisterHit = Net:WaitForChild("RE/RegisterHit")

    local combatThread = false
    pcall(function()
        combatThread = require(Modules.Flags).COMBAT_REMOTE_THREAD or false
    end)

    local SendHitsToServer = nil
    task.defer(function()
        local playerScripts = plr:WaitForChild("PlayerScripts")
        local localScript = playerScripts:FindFirstChildOfClass("LocalScript")
        while not localScript do
            playerScripts.ChildAdded:Wait()
            localScript = playerScripts:FindFirstChildOfClass("LocalScript")
        end
        if getsenv then
            local ok, env = pcall(getsenv, localScript)
            if ok and env then
                SendHitsToServer = (env._G and env._G.SendHitsToServer) or env.SendHitsToServer
            end
        end
    end)

    local HitboxLimbs = {"RightLowerArm", "RightUpperArm", "LeftLowerArm", "LeftUpperArm", "RightHand", "LeftHand"}
    local lastAttackTick = 0
    local comboDebounce = 0
    local m1Combo = 0

    local function IsAlive(character)
        if not character then return false end
        local hum = character:FindFirstChild("Humanoid")
        return hum and hum.Health > 0
    end

    local function IsStunned(humanoid)
        for _, name in ipairs({"Stun", "Stun Value", "StunValue"}) do
            local val = humanoid:FindFirstChild(name)
            if val and val.Value > 0 then return true end
        end
        return false
    end

    local function GetCombo()
        local combo = (tick() - comboDebounce <= 0.4) and m1Combo or 0
        combo = combo >= 4 and 1 or combo + 1
        comboDebounce = tick()
        m1Combo = combo
        return combo
    end

    local function ProcessEnemies(folder, originPos, distance, isPlayerFolder)
        local enemyRootPart = nil
        local others = {}
        for _, enemy in folder:GetChildren() do
            local hitPart = enemy:FindFirstChild(HitboxLimbs[math.random(#HitboxLimbs)])
                or enemy:FindFirstChild("HumanoidRootPart")
                or enemy.PrimaryPart
            if hitPart and enemy ~= plr.Character and IsAlive(enemy) then
                if isPlayerFolder then
                    local p = Players:GetPlayerFromCharacter(enemy)
                    if p and p == plr then continue end
                end
                if (originPos - hitPart.Position).Magnitude <= distance then
                    if enemyRootPart then
                        table.insert(others, {enemy, hitPart})
                    else
                        enemyRootPart = hitPart
                    end
                end
            end
        end
        return enemyRootPart, others
    end

    local function UseFruitM1(character, tool)
        local pos = character:GetPivot().Position
        local closestPart, closestChar = nil, nil

        for _, enemy in WS.Enemies:GetChildren() do
            local hrp = enemy:FindFirstChild("HumanoidRootPart")
            if hrp and IsAlive(enemy) and (pos - hrp.Position).Magnitude < 60 then
                closestPart = hrp
                closestChar = enemy
            end
        end

        if WS:FindFirstChild("intRaid") then
            for _, enemy in WS.intRaid:GetChildren() do
                local hrp = enemy:FindFirstChild("HumanoidRootPart")
                if hrp and (pos - hrp.Position).Magnitude < 120 then
                    closestPart = hrp
                    closestChar = enemy
                end
            end
        end

        for _, boat in WS.intBoats:GetChildren() do
            if boat:FindFirstChild("Engine") and boat:FindFirstChild("Health") and boat.Health.Value > 0 then
                if (pos - boat.Engine.Position).Magnitude < 200 then
                    closestPart = boat.Engine
                    closestChar = boat
                end
            end
        end

        if closestChar and closestPart then
            local direction = (closestPart.Position - pos).Unit
            pcall(function()
                tool.LeftClickRemote:FireServer(direction, 1)
            end)
        end
    end

    local function UseNormalClick(character, debounceVal)
        local pos = character:GetPivot().Position
        local enemyRootPart1, others1 = ProcessEnemies(WS.Enemies, pos, 100, false)
        local enemyRootPart2, others2 = ProcessEnemies(WS.Characters, pos, 100, true)

        local mainTarget = enemyRootPart1 or enemyRootPart2
        local allHits = {}
        for _, v in others1 do table.insert(allHits, v) end
        for _, v in others2 do table.insert(allHits, v) end

        if mainTarget then
            if not combatThread or not SendHitsToServer then
                if not combatThread then
                    pcall(function()
                        VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 1)
                        task.wait(0.05)
                        VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 1)
                    end)
                else
                    pcall(function() RegisterAttack:FireServer(debounceVal) end)
                    pcall(function() RegisterHit:FireServer(mainTarget, allHits) end)
                end
            else
                pcall(function() RegisterAttack:FireServer(debounceVal) end)
                pcall(function() SendHitsToServer(mainTarget, allHits) end)
            end
        end
    end

    local function Attack()
        if not _G.FastAttack then return end
        local character = plr.Character
        if not IsAlive(character) then return end

        local humanoid = character.Humanoid
        local tool = character:FindFirstChildOfClass("Tool")
        if not tool then return end

        local tooltip = tool.ToolTip
        local toolName = tool.Name

        if tooltip ~= "Melee" and tooltip ~= "Sword" and tooltip ~= "Blox Fruit" then return end

        if tick() - lastAttackTick < 0.4 then return end
        if IsStunned(humanoid) then return end

        lastAttackTick = tick()
        local combo = GetCombo()
        local debounceVal = 0.4 + (combo >= 4 and 0.05 or 0)

        if tooltip ~= "Blox Fruit" then
            UseNormalClick(character, debounceVal)
            return
        end

        if toolName == "Ice-Ice" or toolName == "Light-Light" then
            UseNormalClick(character, debounceVal)
            return
        end

        if toolName == "Pain-Pain" then
            local closestEnemy = nil
            local closestDist = math.huge
            for _, enemy in WS.Enemies:GetChildren() do
                local hum = enemy:FindFirstChild("Humanoid")
                local hrp = enemy:FindFirstChild("HumanoidRootPart")
                if hum and hum.Health > 0 and hrp then
                    local dist = (character.HumanoidRootPart.Position - hrp.Position).Magnitude
                    if dist < closestDist then
                        closestDist = dist
                        closestEnemy = enemy
                    end
                end
            end
            if closestEnemy and closestEnemy:FindFirstChild("HumanoidRootPart") then
                local targetPos = closestEnemy.HumanoidRootPart.Position
                pcall(function() tool.LeftClickRemote:FireServer(targetPos, 1, true) end)
                pcall(function() tool.LeftClickRemote:FireServer(targetPos, 2, true) end)
                pcall(function() tool.LeftClickRemote:FireServer(targetPos, 3, true) end)
                pcall(function() tool.LeftClickRemote:FireServer(targetPos, 4, false) end)
                task.wait(0.4)
            end
            return
        end

        if tool:FindFirstChild("LeftClickRemote") then
            UseFruitM1(character, tool)
        end
    end

    task.spawn(function()
        while task.wait(0.1) do
            if _G.FastAttack then
                Attack()
            end
        end
    end)

    RunService.RenderStepped:Connect(function()
        if _G.FastAttack then
            Attack()
        end
    end)

    local currentChar = plr.Character or plr.CharacterAdded:Wait()
    local function ResetState()
        m1Combo = 0
        lastAttackTick = 0
        comboDebounce = 0
    end
    currentChar.ChildAdded:Connect(function(child)
        if child:IsA("Tool") then ResetState() end
    end)
    plr.CharacterAdded:Connect(function(char)
        char.ChildAdded:Connect(function(child)
            if child:IsA("Tool") then ResetState() end
        end)
        ResetState()
    end)
end
function CheckQuest() 
    MyLevel = game:GetService("Players").LocalPlayer.Data.Level.Value
    if World1 then
        if (MyLevel >= 1 and MyLevel <= 9) or SelectMonster == "Bandit" then
            Mon = "Bandit"
            LevelQuest = 1
            NameQuest = "BanditQuest1"
            NameMon = "Bandit"
            CFrameQuest = CFrame.new(1059.37195, 15.4495068, 1550.4231, 0.939700544, -0, -0.341998369, 0, 1, -0, 0.341998369, 0, 0.939700544)
            CFrameMon = CFrame.new(1045.962646484375, 27.00250816345215, 1560.8203125)              
        elseif (MyLevel >= 10 and MyLevel <= 14) or SelectMonster == "Monkey" then
            Mon = "Monkey"
            LevelQuest = 1
            NameQuest = "JungleQuest"
            NameMon = "Monkey"
            CFrameQuest = CFrame.new(-1598.08911, 35.5501175, 153.377838, 0, 0, 1, 0, 1, -0, -1, 0, 0)
            CFrameMon = CFrame.new(-1448.51806640625, 67.85301208496094, 11.46579647064209)                
        elseif (MyLevel >= 15 and MyLevel <= 29) or SelectMonster == "Gorilla" then
            Mon = "Gorilla"
            LevelQuest = 2
            NameQuest = "JungleQuest"
            NameMon = "Gorilla"
            CFrameQuest = CFrame.new(-1598.08911, 35.5501175, 153.377838, 0, 0, 1, 0, 1, -0, -1, 0, 0)
            CFrameMon = CFrame.new(-1129.8836669921875, 40.46354675292969, -525.4237060546875)
        elseif (MyLevel >= 30 and MyLevel <= 39) or SelectMonster == "Pirate" then
            Mon = "Pirate"
            LevelQuest = 1
            NameQuest = "BuggyQuest1"
            NameMon = "Pirate"
            CFrameQuest = CFrame.new(-1141.07483, 4.10001802, 3831.5498, 0.965929627, -0, -0.258804798, 0, 1, -0, 0.258804798, 0, 0.965929627)
            CFrameMon = CFrame.new(-1103.513427734375, 13.752052307128906, 3896.091064453125)                
        elseif (MyLevel >= 40 and MyLevel <= 59) or SelectMonster == "Brute" then
            Mon = "Brute"
            LevelQuest = 2
            NameQuest = "BuggyQuest1"
            NameMon = "Brute"
            CFrameQuest = CFrame.new(-1141.07483, 4.10001802, 3831.5498, 0.965929627, -0, -0.258804798, 0, 1, -0, 0.258804798, 0, 0.965929627)
            CFrameMon = CFrame.new(-1140.083740234375, 14.809885025024414, 4322.92138671875)
        elseif (MyLevel >= 60 and MyLevel <= 74) or SelectMonster == "Desert Bandit" then
            Mon = "Desert Bandit"
            LevelQuest = 1
            NameQuest = "DesertQuest"
            NameMon = "Desert Bandit"
            CFrameQuest = CFrame.new(894.488647, 5.14000702, 4392.43359, 0.819155693, -0, -0.573571265, 0, 1, -0, 0.573571265, 0, 0.819155693)
            CFrameMon = CFrame.new(924.7998046875, 6.44867467880249, 4481.5859375)            
        elseif (MyLevel >= 75 and MyLevel <= 89) or SelectMonster == "Desert Officer" then
            Mon = "Desert Officer"
            LevelQuest = 2
            NameQuest = "DesertQuest"
            NameMon = "Desert Officer"
            CFrameQuest = CFrame.new(894.488647, 5.14000702, 4392.43359, 0.819155693, -0, -0.573571265, 0, 1, -0, 0.573571265, 0, 0.819155693)
            CFrameMon = CFrame.new(1608.2822265625, 8.614224433898926, 4371.00732421875)               
        elseif (MyLevel >= 90 and MyLevel <= 99) or SelectMonster == "Snow Bandit" then
            Mon = "Snow Bandit"
            LevelQuest = 1
            NameQuest = "SnowQuest"
            NameMon = "Snow Bandit"
            CFrameQuest = CFrame.new(1389.74451, 88.1519318, -1298.90796, -0.342042685, 0, 0.939684391, 0, 1, 0, -0.939684391, 0, -0.342042685)
            CFrameMon = CFrame.new(1354.347900390625, 87.27277374267578, -1393.946533203125)
            
        elseif (MyLevel >= 100 and MyLevel <= 119) or SelectMonster == "Snowman" then
            Mon = "Snowman"
            LevelQuest = 2
            NameQuest = "SnowQuest"
            NameMon = "Snowman"
            CFrameQuest = CFrame.new(1389.74451, 88.1519318, -1298.90796, -0.342042685, 0, 0.939684391, 0, 1, 0, -0.939684391, 0, -0.342042685)
            CFrameMon = CFrame.new(1201.6412353515625, 144.57958984375, -1550.0670166015625)
        elseif (MyLevel >= 120 and MyLevel <= 149) or SelectMonster == "Chief Petty Officer" then
            Mon = "Chief Petty Officer"
            LevelQuest = 1
            NameQuest = "MarineQuest2"
            NameMon = "Chief Petty Officer"
            CFrameQuest = CFrame.new(-5039.58643, 27.3500385, 4324.68018, 0, 0, -1, 0, 1, 0, 1, 0, 0)
            CFrameMon = CFrame.new(-4881.23095703125, 22.65204429626465, 4273.75244140625)
        elseif (MyLevel >= 150 and MyLevel <= 174) or SelectMonster == "Sky Bandit" then
            Mon = "Sky Bandit"
            LevelQuest = 1
            NameQuest = "SkyQuest"
            NameMon = "Sky Bandit"
            CFrameQuest = CFrame.new(-4839.53027, 716.368591, -2619.44165, 0.866007268, 0, 0.500031412, 0, 1, 0, -0.500031412, 0, 0.866007268)
            CFrameMon = CFrame.new(-4953.20703125, 295.74420166015625, -2899.22900390625)
            
        elseif (MyLevel >= 175 and MyLevel <= 189) or SelectMonster == "Dark Master" then
            Mon = "Dark Master"
            LevelQuest = 2
            NameQuest = "SkyQuest"
            NameMon = "Dark Master"
            CFrameQuest = CFrame.new(-4839.53027, 716.368591, -2619.44165, 0.866007268, 0, 0.500031412, 0, 1, 0, -0.500031412, 0, 0.866007268)
            CFrameMon = CFrame.new(-5259.8447265625, 391.3976745605469, -2229.035400390625)
        elseif (MyLevel >= 190 and MyLevel <= 209) or SelectMonster == "Prisoner" then
            Mon = "Prisoner"
            LevelQuest = 1
            NameQuest = "PrisonerQuest"
            NameMon = "Prisoner"
            CFrameQuest = CFrame.new(5308.93115, 1.65517521, 475.120514, -0.0894274712, -5.00292918e-09, -0.995993316, 1.60817859e-09, 1, -5.16744869e-09, 0.995993316, -2.06384709e-09, -0.0894274712)
            CFrameMon = CFrame.new(5098.9736328125, -0.3204058110713959, 474.2373352050781)
        elseif (MyLevel >= 210 and MyLevel <= 249) or SelectMonster == "Dangerous Prisone" then
            Mon = "Dangerous Prisoner"
            LevelQuest = 2
            NameQuest = "PrisonerQuest"
            NameMon = "Dangerous Prisoner"
            CFrameQuest = CFrame.new(5308.93115, 1.65517521, 475.120514, -0.0894274712, -5.00292918e-09, -0.995993316, 1.60817859e-09, 1, -5.16744869e-09, 0.995993316, -2.06384709e-09, -0.0894274712)
            CFrameMon = CFrame.new(5654.5634765625, 15.633401870727539, 866.2991943359375)
        elseif (MyLevel >= 250 and MyLevel <= 274) or SelectMonster == "Toga Warrior" then
            Mon = "Toga Warrior"
            LevelQuest = 1
            NameQuest = "ColosseumQuest"
            NameMon = "Toga Warrior"
            CFrameQuest = CFrame.new(-1580.04663, 6.35000277, -2986.47534, -0.515037298, 0, -0.857167721, 0, 1, 0, 0.857167721, 0, -0.515037298)
            CFrameMon = CFrame.new(-1820.21484375, 51.68385696411133, -2740.6650390625)
        elseif (MyLevel >= 275 and MyLevel <= 299) or SelectMonster == "Gladiator" then
            Mon = "Gladiator"
            LevelQuest = 2
            NameQuest = "ColosseumQuest"
            NameMon = "Gladiator"
            CFrameQuest = CFrame.new(-1580.04663, 6.35000277, -2986.47534, -0.515037298, 0, -0.857167721, 0, 1, 0, 0.857167721, 0, -0.515037298)
            CFrameMon = CFrame.new(-1292.838134765625, 56.380882263183594, -3339.031494140625)
        elseif (MyLevel >= 300 and MyLevel <= 324) or SelectMonster == "Military Soldier" then
            Mon = "Military Soldier"
            LevelQuest = 1
            NameQuest = "MagmaQuest"
            NameMon = "Military Soldier"
            CFrameQuest = CFrame.new(-5313.37012, 10.9500084, 8515.29395, -0.499959469, 0, 0.866048813, 0, 1, 0, -0.866048813, 0, -0.499959469)
            CFrameMon = CFrame.new(-5411.16455078125, 11.081554412841797, 8454.29296875)
        elseif (MyLevel >= 325 and MyLevel <= 374) or SelectMonster == "Military Spy" then
            Mon = "Military Spy"
            LevelQuest = 2
            NameQuest = "MagmaQuest"
            NameMon = "Military Spy"
            CFrameQuest = CFrame.new(-5313.37012, 10.9500084, 8515.29395, -0.499959469, 0, 0.866048813, 0, 1, 0, -0.866048813, 0, -0.499959469)
            CFrameMon = CFrame.new(-5802.8681640625, 86.26241302490234, 8828.859375)
        elseif (MyLevel >= 375 and MyLevel <= 399) or SelectMonster == "Fishman Warrior" then
            Mon = "Fishman Warrior"
            LevelQuest = 1
            NameQuest = "FishmanQuest"
            NameMon = "Fishman Warrior"
            CFrameQuest = CFrame.new(61122.65234375, 18.497442245483, 1569.3997802734)
            CFrameMon = CFrame.new(60878.30078125, 18.482830047607422, 1543.7574462890625)
            if _G.AutoFarm and (CFrameQuest.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 10000 then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(61163.8515625, 11.6796875, 1819.7841796875))
            end
        elseif (MyLevel >= 400 and MyLevel <= 449) or SelectMonster == "Fishman Commando" then
            Mon = "Fishman Commando"
            LevelQuest = 2
            NameQuest = "FishmanQuest"
            NameMon = "Fishman Commando"
            CFrameQuest = CFrame.new(61122.65234375, 18.497442245483, 1569.3997802734)
            CFrameMon = CFrame.new(61922.6328125, 18.482830047607422, 1493.934326171875)
            if _G.AutoFarm and (CFrameQuest.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 10000 then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(61163.8515625, 11.6796875, 1819.7841796875))
            end
        elseif (MyLevel >= 450 and MyLevel <= 474) or SelectMonster == "God's Guard" then
            Mon = "God's Guard"
            LevelQuest = 1
            NameQuest = "SkyExp1Quest"
            NameMon = "God's Guard"
            CFrameQuest = CFrame.new(-4721.88867, 843.874695, -1949.96643, 0.996191859, -0, -0.0871884301, 0, 1, -0, 0.0871884301, 0, 0.996191859)
            CFrameMon = CFrame.new(-4710.04296875, 845.2769775390625, -1927.3079833984375)
            if _G.AutoFarm and (CFrameQuest.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 10000 then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(-4607.82275, 872.54248, -1667.55688))
            end
        elseif (MyLevel >= 475 and MyLevel <= 524) or SelectMonster == "Shanda" then
            Mon = "Shanda"
            LevelQuest = 2
            NameQuest = "SkyExp1Quest"
            NameMon = "Shanda"
            CFrameQuest = CFrame.new(-7859.09814, 5544.19043, -381.476196, -0.422592998, 0, 0.906319618, 0, 1, 0, -0.906319618, 0, -0.422592998)
            CFrameMon = CFrame.new(-7678.48974609375, 5566.40380859375, -497.2156066894531)
            if _G.AutoFarm and (CFrameQuest.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 10000 then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(-7894.6176757813, 5547.1416015625, -380.29119873047))
            end
        elseif (MyLevel >= 525 and MyLevel <= 549) or SelectMonster == "Royal Squad" then
            Mon = "Royal Squad"
            LevelQuest = 1
            NameQuest = "SkyExp2Quest"
            NameMon = "Royal Squad"
            CFrameQuest = CFrame.new(-7906.81592, 5634.6626, -1411.99194, 0, 0, -1, 0, 1, 0, 1, 0, 0)
            CFrameMon = CFrame.new(-7624.25244140625, 5658.13330078125, -1467.354248046875)
        elseif (MyLevel >= 550 and MyLevel <= 624) or SelectMonster == "Royal Soldier" then
            Mon = "Royal Soldier"
            LevelQuest = 2
            NameQuest = "SkyExp2Quest"
            NameMon = "Royal Soldier"
            CFrameQuest = CFrame.new(-7906.81592, 5634.6626, -1411.99194, 0, 0, -1, 0, 1, 0, 1, 0, 0)
            CFrameMon = CFrame.new(-7836.75341796875, 5645.6640625, -1790.6236572265625)
        elseif (MyLevel >= 625 and MyLevel <= 649) or SelectMonster == "Galley Pirate" then
            Mon = "Galley Pirate"
            LevelQuest = 1
            NameQuest = "FountainQuest"
            NameMon = "Galley Pirate"
            CFrameQuest = CFrame.new(5259.81982, 37.3500175, 4050.0293, 0.087131381, 0, 0.996196866, 0, 1, 0, -0.996196866, 0, 0.087131381)
            CFrameMon = CFrame.new(5551.02197265625, 78.90135192871094, 3930.412841796875)
        elseif MyLevel >= 650 or SelectMonster == "Galley Captain" then
            Mon = "Galley Captain"
            LevelQuest = 2
            NameQuest = "FountainQuest"
            NameMon = "Galley Captain"
            CFrameQuest = CFrame.new(5259.81982, 37.3500175, 4050.0293, 0.087131381, 0, 0.996196866, 0, 1, 0, -0.996196866, 0, 0.087131381)
            CFrameMon = CFrame.new(5441.95166015625, 42.50205993652344, 4950.09375)
        end
       elseif World2 then
        if (MyLevel >= 700 and MyLevel <= 724) or SelectMonster == "Raider" then
            Mon = "Raider"
            LevelQuest = 1
            NameQuest = "Area1Quest"
            NameMon = "Raider"
            CFrameQuest = CFrame.new(-429.543518, 71.7699966, 1836.18188, -0.22495985, 0, -0.974368095, 0, 1, 0, 0.974368095, 0, -0.22495985)
            CFrameMon = CFrame.new(-728.3267211914062, 52.779319763183594, 2345.7705078125)
        elseif (MyLevel >= 725 and MyLevel <= 774) or SelectMonster == "Mercenary" then
            Mon = "Mercenary"
            LevelQuest = 2
            NameQuest = "Area1Quest"
            NameMon = "Mercenary"
            CFrameQuest = CFrame.new(-429.543518, 71.7699966, 1836.18188, -0.22495985, 0, -0.974368095, 0, 1, 0, 0.974368095, 0, -0.22495985)
            CFrameMon = CFrame.new(-1004.3244018554688, 80.15886688232422, 1424.619384765625)
        elseif (MyLevel >= 775 and MyLevel <= 799) or SelectMonster == "Swan Pirate" then
            Mon = "Swan Pirate"
            LevelQuest = 1
            NameQuest = "Area2Quest"
            NameMon = "Swan Pirate"
            CFrameQuest = CFrame.new(638.43811, 71.769989, 918.282898, 0.139203906, 0, 0.99026376, 0, 1, 0, -0.99026376, 0, 0.139203906)
            CFrameMon = CFrame.new(1068.664306640625, 137.61428833007812, 1322.1060791015625)
        elseif (MyLevel >= 800 and MyLevel <= 874) or SelectMonster == "Factory Staff" then
            Mon = "Factory Staff"
            NameQuest = "Area2Quest"
            LevelQuest = 2
            NameMon = "Factory Staff"
            CFrameQuest = CFrame.new(632.698608, 73.1055908, 918.666321, -0.0319722369, 8.96074881e-10, -0.999488771, 1.36326533e-10, 1, 8.92172336e-10, 0.999488771, -1.07732087e-10, -0.0319722369)
            CFrameMon = CFrame.new(73.078, 67431640625, 81.86344146728516, -27.470672607421875)
        elseif (MyLevel >= 875 and MyLevel <= 899) or SelectMonster == "Marine Lieutenant" then           
            Mon = "Marine Lieutenant"
            LevelQuest = 1
            NameQuest = "MarineQuest3"
            NameMon = "Marine Lieutenant"
            CFrameQuest = CFrame.new(-2440.79639, 71.7140732, -3216.06812, 0.866007268, 0, 0.500031412, 0, 1, 0, -0.500031412, 0, 0.866007268)
            CFrameMon = CFrame.new(-2821.372314453125, 75.89727783203125, -3070.089111328125)
        elseif (MyLevel >= 900 and MyLevel <= 949) or SelectMonster == "Marine Captain" then
            Mon = "Marine Captain"
            LevelQuest = 2
            NameQuest = "MarineQuest3"
            NameMon = "Marine Captain"
            CFrameQuest = CFrame.new(-2440.79639, 71.7140732, -3216.06812, 0.866007268, 0, 0.500031412, 0, 1, 0, -0.500031412, 0, 0.866007268)
            CFrameMon = CFrame.new(-1861.2310791015625, 80.17658233642578, -3254.697509765625)
        elseif (MyLevel >= 950 and MyLevel <= 974) or SelectMonster == "Zombie" then
            Mon = "Zombie"
            LevelQuest = 1
            NameQuest = "ZombieQuest"
            NameMon = "Zombie"
            CFrameQuest = CFrame.new(-5497.06152, 47.5923004, -795.237061, -0.29242146, 0, -0.95628953, 0, 1, 0, 0.95628953, 0, -0.29242146)
            CFrameMon = CFrame.new(-5657.77685546875, 78.96973419189453, -928.68701171875)
        elseif (MyLevel >= 975 and MyLevel <= 999) or SelectMonster == "Vampire" then
            Mon = "Vampire"
            LevelQuest = 2
            NameQuest = "ZombieQuest"
            NameMon = "Vampire"
            CFrameQuest = CFrame.new(-5497.06152, 47.5923004, -795.237061, -0.29242146, 0, -0.95628953, 0, 1, 0, 0.95628953, 0, -0.29242146)
            CFrameMon = CFrame.new(-6037.66796875, 32.18463897705078, -1340.6597900390625)
        elseif (MyLevel >= 1000 and MyLevel <= 1049) or SelectMonster == "Snow Trooper" then
            Mon = "Snow Trooper"
            LevelQuest = 1
            NameQuest = "SnowMountainQuest"
            NameMon = "Snow Trooper"
            CFrameQuest = CFrame.new(609.858826, 400.119904, -5372.25928, -0.374604106, 0, 0.92718488, 0, 1, 0, -0.92718488, 0, -0.374604106)
            CFrameMon = CFrame.new(549.1473388671875, 427.3870544433594, -5563.69873046875)
        elseif (MyLevel >= 1050 and MyLevel <= 1099) or SelectMonster == "Winter Warrior" then
            Mon = "Winter Warrior"
            LevelQuest = 2
            NameQuest = "SnowMountainQuest"
            NameMon = "Winter Warrior"
            CFrameQuest = CFrame.new(609.858826, 400.119904, -5372.25928, -0.374604106, 0, 0.92718488, 0, 1, 0, -0.92718488, 0, -0.374604106)
            CFrameMon = CFrame.new(1142.7451171875, 475.6398010253906, -5199.41650390625)
        elseif (MyLevel >= 1100 and MyLevel <= 1124) or SelectMonster == "Lab Subordinate" then
            Mon = "Lab Subordinate"
            LevelQuest = 1
            NameQuest = "IceSideQuest"
            NameMon = "Lab Subordinate"
            CFrameQuest = CFrame.new(-6064.06885, 15.2422857, -4902.97852, 0.453972578, -0, -0.891015649, 0, 1, -0, 0.891015649, 0, 0.453972578)
            CFrameMon = CFrame.new(-5707.4716796875, 15.951709747314453, -4513.39208984375)
        elseif (MyLevel >= 1125 and MyLevel <= 1174) or SelectMonster == "Horned Warrior" then
            Mon = "Horned Warrior"
            LevelQuest = 2
            NameQuest = "IceSideQuest"
            NameMon = "Horned Warrior"
            CFrameQuest = CFrame.new(-6064.06885, 15.2422857, -4902.97852, 0.453972578, -0, -0.891015649, 0, 1, -0, 0.891015649, 0, 0.453972578)
            CFrameMon = CFrame.new(-6341.36669921875, 15.951770782470703, -5723.162109375)
        elseif (MyLevel >= 1175 and MyLevel <= 1199) or SelectMonster == "Magma Ninja" then
            Mon = "Magma Ninja"
            LevelQuest = 1
            NameQuest = "FireSideQuest"
            NameMon = "Magma Ninja"
            CFrameQuest = CFrame.new(-5428.03174, 15.0622921, -5299.43457, -0.882952213, 0, 0.469463557, 0, 1, 0, -0.469463557, 0, -0.882952213)
            CFrameMon = CFrame.new(-5449.6728515625, 76.65874481201172, -5808.20068359375)
        elseif (MyLevel >= 1200 and MyLevel <= 1249) or SelectMonster == "Lava Pirate" then
            Mon = "Lava Pirate"
            LevelQuest = 2
            NameQuest = "FireSideQuest"
            NameMon = "Lava Pirate"
            CFrameQuest = CFrame.new(-5428.03174, 15.0622921, -5299.43457, -0.882952213, 0, 0.469463557, 0, 1, 0, -0.469463557, 0, -0.882952213)
            CFrameMon = CFrame.new(-5213.33154296875, 49.73788070678711, -4701.451171875)
        elseif (MyLevel >= 1250 and MyLevel <= 1274) or SelectMonster == "Ship Deckhand" then
            Mon = "Ship Deckhand"
            LevelQuest = 1
            NameQuest = "ShipQuest1"
            NameMon = "Ship Deckhand"
            CFrameQuest = CFrame.new(1037.80127, 125.092171, 32911.6016)         
            CFrameMon = CFrame.new(1212.0111083984375, 150.79205322265625, 33059.24609375)    
            if _G.AutoFarm and (CFrameQuest.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 10000 then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
            end
        elseif (MyLevel >= 1275 and MyLevel <= 1299) or SelectMonster == "Ship Engineer" then
            Mon = "Ship Engineer"
            LevelQuest = 2
            NameQuest = "ShipQuest1"
            NameMon = "Ship Engineer"
            CFrameQuest = CFrame.new(1037.80127, 125.092171, 32911.6016)   
            CFrameMon = CFrame.new(919.4786376953125, 43.54401397705078, 32779.96875)   
            if _G.AutoFarm and (CFrameQuest.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 10000 then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
            end             
        elseif (MyLevel >= 1300 and MyLevel <= 1324) or SelectMonster == "Ship Steward" then
            Mon = "Ship Steward"
            LevelQuest = 1
            NameQuest = "ShipQuest2"
            NameMon = "Ship Steward"
            CFrameQuest = CFrame.new(968.80957, 125.092171, 33244.125)         
            CFrameMon = CFrame.new(919.4385375976562, 129.55599975585938, 33436.03515625)      
            if _G.AutoFarm and (CFrameQuest.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 10000 then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
            end
        elseif (MyLevel >= 1325 and MyLevel <= 1349) or SelectMonster == "Ship Officer" then
            Mon = "Ship Officer"
            LevelQuest = 2
            NameQuest = "ShipQuest2"
            NameMon = "Ship Officer"
            CFrameQuest = CFrame.new(968.80957, 125.092171, 33244.125)
            CFrameMon = CFrame.new(1036.0179443359375, 181.4390411376953, 33315.7265625)
            if _G.AutoFarm and (CFrameQuest.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 10000 then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
            end
        elseif (MyLevel >= 1350 and MyLevel <= 1374) or SelectMonster == "Arctic Warrior" then
            Mon = "Arctic Warrior"
            LevelQuest = 1
            NameQuest = "FrostQuest"
            NameMon = "Arctic Warrior"
            CFrameQuest = CFrame.new(5667.6582, 26.7997818, -6486.08984, -0.933587909, 0, -0.358349502, 0, 1, 0, 0.358349502, 0, -0.933587909)
            CFrameMon = CFrame.new(5966.24609375, 62.97002029418945, -6179.3828125)
            if _G.AutoFarm and (CFrameQuest.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 10000 then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(-6508.5581054688, 5000.034996032715, -132.83953857422))
            end
        elseif (MyLevel >= 1375 and MyLevel <= 1424) or SelectMonster == "Snow Lurker" then
            Mon = "Snow Lurker"
            LevelQuest = 2
            NameQuest = "FrostQuest"
            NameMon = "Snow Lurker"
            CFrameQuest = CFrame.new(5667.6582, 26.7997818, -6486.08984, -0.933587909, 0, -0.358349502, 0, 1, 0, 0.358349502, 0, -0.933587909)
            CFrameMon = CFrame.new(5407.07373046875, 69.19437408447266, -6880.88037109375)
        elseif (MyLevel >= 1425 and MyLevel <= 1449) or SelectMonster == "Sea Soldier" then
            Mon = "Sea Soldier"
            LevelQuest = 1
            NameQuest = "ForgottenQuest"
            NameMon = "Sea Soldier"
            CFrameQuest = CFrame.new(-3054.44458, 235.544281, -10142.8193, 0.990270376, -0, -0.13915664, 0, 1, -0, 0.13915664, 0, 0.990270376)
            CFrameMon = CFrame.new(-3028.2236328125, 64.67451477050781, -9775.4267578125)
        elseif MyLevel >= 1450 or SelectMonster == "Water Fighter" then
            Mon = "Water Fighter"
            LevelQuest = 2
            NameQuest = "ForgottenQuest"
            NameMon = "Water Fighter"
            CFrameQuest = CFrame.new(-3054.44458, 235.544281, -10142.8193, 0.990270376, -0, -0.13915664, 0, 1, -0, 0.13915664, 0, 0.990270376)
            CFrameMon = CFrame.new(-3352.9013671875, 285.01556396484375, -10534.841796875)
        end
            elseif World3 then
       if (MyLevel >= 1500 and MyLevel <= 1524) or SelectMonster == "Pirate Millionaire" then
            Mon = "Pirate Millionaire"
            LevelQuest = 1
            NameQuest = "PiratePortQuest"
            NameMon = "Pirate Millionaire"
            CFrameQuest = CFrame.new(-450.104645, 107.681458, 5950.72607, 0.957107544, -0, -0.289732844, 0, 1, -0, 0.289732844, 0, 0.957107544)
            CFrameMon = CFrame.new(-245.9963836669922, 47.30615234375, 5584.1005859375)
        elseif (MyLevel >= 1525 and MyLevel <= 1574) or SelectMonster == "Pistol Billionaire" then
            Mon = "Pistol Billionaire"
            LevelQuest = 2
            NameQuest = "PiratePortQuest"
            NameMon = "Pistol Billionaire"
            CFrameQuest = CFrame.new(-450.104645, 107.681458, 5950.72607, 0.957107544, -0, -0.289732844, 0, 1, -0, 0.289732844, 0, 0.957107544)
            CFrameMon = CFrame.new(-54.8110352, 83.7698746, 5947.84082, -0.965929747, 0, 0.258804798, 0, 1, 0, -0.258804798, 0, -0.965929747)
        elseif (MyLevel >= 1575 and MyLevel <= 1599) or SelectMonster == "Dragon Crew Warrior" then
            Mon = "Dragon Crew Warrior"
            LevelQuest = 1
            NameQuest = "DragonCrewQuest"
            NameMon = "Dragon Crew Warrior"
            CFrameQuest = CFrame.new(6750.4931640625, 127.44916534423828, -711.0308837890625)
            CFrameMon = CFrame.new(6709.76367, 52.3442993, -1139.02966, -0.763515472, 0, 0.645789504, 0, 1, 0, -0.645789504, 0, -0.763515472)          
        elseif (MyLevel >= 1600 and MyLevel <= 1624) or SelectMonster == "Dragon Crew Archer" then
            Mon = "Dragon Crew Archer"
            NameQuest = "DragonCrewQuest"
            LevelQuest = 2
            NameMon = "Dragon Crew Archer"
            CFrameQuest = CFrame.new(6750.4931640625, 127.44916534423828, -711.0308837890625)
            CFrameMon = CFrame.new(6668.76172, 481.376923, 329.12207, -0.121787429, 0, -0.992556155, 0, 1, 0, 0.992556155, 0, -0.121787429)
        elseif (MyLevel >= 1625 and MyLevel <= 1649) or SelectMonster == "Hydra Enforcer" then
            Mon = "Hydra Enforcer"
            NameQuest = "VenomCrewQuest"
            LevelQuest = 1
            NameMon = "Hydra Enforcer"
            CFrameQuest = CFrame.new(5206.40185546875, 1004.10498046875, 748.3504638671875)
            CFrameMon = CFrame.new(4547.11523, 1003.10217, 334.194824, 0.388810456, -0, -0.921317935, 0, 1, -0, 0.921317935, 0, 0.388810456)
        elseif (MyLevel >= 1650 and MyLevel <= 1699) or SelectMonster == "Venomous Assailant" then
            Mon = "Venomous Assailant"
            NameQuest = "VenomCrewQuest"
            LevelQuest = 2
            NameMon = "Venomous Assailant"
            CFrameQuest = CFrame.new(5206.40185546875, 1004.10498046875, 748.3504638671875)
            CFrameMon = CFrame.new(4674.92676, 1134.82654, 996.308838, 0.731321394, -0, -0.682033002, 0, 1, -0, 0.682033002, 0, 0.731321394)
        elseif (MyLevel >= 1700 and MyLevel <= 1724) or SelectMonster == "Marine Commodore" then
            Mon = "Marine Commodore"
            LevelQuest = 1
            NameQuest = "MarineTreeIsland"
            NameMon = "Marine Commodore"
            CFrameQuest = CFrame.new(2481.09228515625, 74.27049255371094, -6779.640625)
            CFrameMon = CFrame.new(2577.25391, 75.6100006, -7739.87207, 0.499959469, 0, 0.866048813, 0, 1, 0, -0.866048813, 0, 0.499959469)
        elseif (MyLevel >= 1725 and MyLevel <= 1774) or SelectMonster == "Marine Rear Admiral" then
            Mon = "Marine Rear Admiral"
            LevelQuest = 2
            NameQuest = "MarineTreeIsland"
            NameMon = "Marine Rear Admiral"
            CFrameQuest = CFrame.new(2481.09228515625, 74.27049255371094, -6779.640625)
            CFrameMon = CFrame.new(3761.81006, 123.912003, -6823.52197, 0.961273968, 0, 0.275594592, 0, 1, 0, -0.275594592, 0, 0.961273968)
        elseif (MyLevel >= 1775 and MyLevel <= 1799) or SelectMonster == "Fishman Raider" then
            Mon = "Fishman Raider"
            LevelQuest = 1
            NameQuest = "DeepForestIsland3"
            NameMon = "Fishman Raider"
            CFrameQuest = CFrame.new(-10581.6563, 330.872955, -8761.18652, -0.882952213, 0, 0.469463557, 0, 1, 0, -0.469463557, 0, -0.882952213)   
            CFrameMon = CFrame.new(-10407.5263671875, 331.76263427734375, -8368.5166015625)
        elseif (MyLevel >= 1800 and MyLevel <= 1824) or SelectMonster == "Fishman Captain" then
            Mon = "Fishman Captain"
            LevelQuest = 2
            NameQuest = "DeepForestIsland3"
            NameMon = "Fishman Captain"
            CFrameQuest = CFrame.new(-10581.6563, 330.872955, -8761.18652, -0.882952213, 0, 0.469463557, 0, 1, 0, -0.469463557, 0, -0.882952213)   
            CFrameMon = CFrame.new(-10994.701171875, 352.38140869140625, -9002.1103515625) 
        elseif (MyLevel >= 1825 and MyLevel <= 1849) or SelectMonster == "Forest Pirate" then
            Mon = "Forest Pirate"
            LevelQuest = 1
            NameQuest = "DeepForestIsland"
            NameMon = "Forest Pirate"
            CFrameQuest = CFrame.new(-13234.04, 331.488495, -7625.40137, 0.707134247, -0, -0.707079291, 0, 1, -0, 0.707079291, 0, 0.707134247)
            CFrameMon = CFrame.new(-13274.478515625, 332.3781433105469, -7769.58056640625)
        elseif (MyLevel >= 1850 and MyLevel <= 1899) or SelectMonster == "Mythological Pirate" then
            Mon = "Mythological Pirate"
            LevelQuest = 2
            NameQuest = "DeepForestIsland"
            NameMon = "Mythological Pirate"
            CFrameQuest = CFrame.new(-13234.04, 331.488495, -7625.40137, 0.707134247, -0, -0.707079291, 0, 1, -0, 0.707079291, 0, 0.707134247)   
            CFrameMon = CFrame.new(-13680.607421875, 501.08154296875, -6991.189453125)
        elseif (MyLevel >= 1900 and MyLevel <= 1924) or SelectMonster == "Jungle Pirate" then
            Mon = "Jungle Pirate"
            LevelQuest = 1
            NameQuest = "DeepForestIsland2"
            NameMon = "Jungle Pirate"
            CFrameQuest = CFrame.new(-12680.3818, 389.971039, -9902.01953, -0.0871315002, 0, 0.996196866, 0, 1, 0, -0.996196866, 0, -0.0871315002)
            CFrameMon = CFrame.new(-12256.16015625, 331.73828125, -10485.8369140625)
        elseif (MyLevel >= 1925 and MyLevel <= 1974) or SelectMonster == "Musketeer Pirate" then
            Mon = "Musketeer Pirate"
            LevelQuest = 2
            NameQuest = "DeepForestIsland2"
            NameMon = "Musketeer Pirate"
            CFrameQuest = CFrame.new(-12680.3818, 389.971039, -9902.01953, -0.0871315002, 0, 0.996196866, 0, 1, 0, -0.996196866, 0, -0.0871315002)
            CFrameMon = CFrame.new(-13457.904296875, 391.545654296875, -9859.177734375)
        elseif (MyLevel >= 1975 and MyLevel <= 1999) or SelectMonster == "Reborn Skeleton" then
            Mon = "Reborn Skeleton"
            LevelQuest = 1
            NameQuest = "HauntedQuest1"
            NameMon = "Reborn Skeleton"
            CFrameQuest = CFrame.new(-9479.2168, 141.215088, 5566.09277, 0, 0, 1, 0, 1, -0, -1, 0, 0)
            CFrameMon = CFrame.new(-8763.7236328125, 165.72299194335938, 6159.86181640625)
        elseif (MyLevel >= 2000 and MyLevel <= 2024) or SelectMonster == "Living Zombie" then
            Mon = "Living Zombie"
            LevelQuest = 2
            NameQuest = "HauntedQuest1"
            NameMon = "Living Zombie"
            CFrameQuest = CFrame.new(-9479.2168, 141.215088, 5566.09277, 0, 0, 1, 0, 1, -0, -1, 0, 0)
            CFrameMon = CFrame.new(-10144.1318359375, 138.62667846679688, 5838.0888671875)
        elseif (MyLevel >= 2025 and MyLevel <= 2049) or SelectMonster == "Demonic Soul" then
            Mon = "Demonic Soul"
            LevelQuest = 1
            NameQuest = "HauntedQuest2"
            NameMon = "Demonic Soul"
            CFrameQuest = CFrame.new(-9516.99316, 172.017181, 6078.46533, 0, 0, -1, 0, 1, 0, 1, 0, 0) 
            CFrameMon = CFrame.new(-9505.8720703125, 172.10482788085938, 6158.9931640625)
        elseif (MyLevel >= 2050 and MyLevel <= 2074) or SelectMonster == "Posessed Mummy" then
            Mon = "Posessed Mummy"
            LevelQuest = 2
            NameQuest = "HauntedQuest2"
            NameMon = "Posessed Mummy"
            CFrameQuest = CFrame.new(-9516.99316, 172.017181, 6078.46533, 0, 0, -1, 0, 1, 0, 1, 0, 0)
            CFrameMon = CFrame.new(-9582.0224609375, 6.251527309417725, 6205.478515625)
        elseif (MyLevel >= 2075 and MyLevel <= 2099) or SelectMonster == "Peanut Scout" then
            Mon = "Peanut Scout"
            LevelQuest = 1
            NameQuest = "NutsIslandQuest"
            NameMon = "Peanut Scout"
            CFrameQuest = CFrame.new(-2104.3908691406, 38.104167938232, -10194.21875, 0, 0, -1, 0, 1, 0, 1, 0, 0)
            CFrameMon = CFrame.new(-2143.241943359375, 47.72198486328125, -10029.9951171875)
        elseif (MyLevel >= 2100 and MyLevel <= 2124) or SelectMonster == "Peanut President" then
            Mon = "Peanut President"
            LevelQuest = 2
            NameQuest = "NutsIslandQuest"
            NameMon = "Peanut President"
            CFrameQuest = CFrame.new(-2104.3908691406, 38.104167938232, -10194.21875, 0, 0, -1, 0, 1, 0, 1, 0, 0)
            CFrameMon = CFrame.new(-1859.35400390625, 38.10316848754883, -10422.4296875)
        elseif (MyLevel >= 2125 and MyLevel <= 2149) or SelectMonster == "Ice Cream Chef" then
            Mon = "Ice Cream Chef"
            LevelQuest = 1
            NameQuest = "IceCreamIslandQuest"
            NameMon = "Ice Cream Chef"
            CFrameQuest = CFrame.new(-820.64825439453, 65.819526672363, -10965.795898438, 0, 0, -1, 0, 1, 0, 1, 0, 0)
            CFrameMon = CFrame.new(-872.24658203125, 65.81957244873047, -10919.95703125)
        elseif (MyLevel >= 2150 and MyLevel <= 2199) or SelectMonster == "Ice Cream Commander" then
            Mon = "Ice Cream Commander"
            LevelQuest = 2
            NameQuest = "IceCreamIslandQuest"
            NameMon = "Ice Cream Commander"
            CFrameQuest = CFrame.new(-820.64825439453, 65.819526672363, -10965.795898438, 0, 0, -1, 0, 1, 0, 1, 0, 0)
            CFrameMon = CFrame.new(-558.06103515625, 112.04895782470703, -11290.7744140625)
        elseif (MyLevel >= 2200 and MyLevel <= 2224) or SelectMonster == "Cookie Crafter" then
            Mon = "Cookie Crafter"
            LevelQuest = 1
            NameQuest = "CakeQuest1"
            NameMon = "Cookie Crafter"
            CFrameQuest = CFrame.new(-2021.32007, 37.7982254, -12028.7295, 0.957576931, -8.80302053e-08, 0.288177818, 6.9301187e-08, 1, 7.51931211e-08, -0.288177818, -5.2032135e-08, 0.957576931)
            CFrameMon = CFrame.new(-2374.13671875, 37.79826354980469, -12125.30859375)
        elseif (MyLevel >= 2225 and MyLevel <= 2249) or SelectMonster == "Cake Guard" then
            Mon = "Cake Guard"
            LevelQuest = 2
            NameQuest = "CakeQuest1"
            NameMon = "Cake Guard"
            CFrameQuest = CFrame.new(-2021.32007, 37.7982254, -12028.7295, 0.957576931, -8.80302053e-08, 0.288177818, 6.9301187e-08, 1, 7.51931211e-08, -0.288177818, -5.2032135e-08, 0.957576931)
            CFrameMon = CFrame.new(-1598.3070068359375, 43.773197174072266, -12244.5810546875)
        elseif (MyLevel >= 2250 and MyLevel <= 2274) or SelectMonster == "Baking Staff" then
            Mon = "Baking Staff"
            LevelQuest = 1
            NameQuest = "CakeQuest2"
            NameMon = "Baking Staff"
            CFrameQuest = CFrame.new(-1927.91602, 37.7981339, -12842.5391, -0.96804446, 4.22142143e-08, 0.250778586, 4.74911062e-08, 1, 1.49904711e-08, -0.250778586, 2.64211941e-08, -0.96804446)
            CFrameMon = CFrame.new(-1887.8099365234375, 77.6185073852539, -12998.3505859375)
        elseif (MyLevel >= 2275 and MyLevel <= 2299) or SelectMonster == "Head Baker" then
            Mon = "Head Baker"
            LevelQuest = 2
            NameQuest = "CakeQuest2"
            NameMon = "Head Baker"
            CFrameQuest = CFrame.new(-1927.91602, 37.7981339, -12842.5391, -0.96804446, 4.22142143e-08, 0.250778586, 4.74911062e-08, 1, 1.49904711e-08, -0.250778586, 2.64211941e-08, -0.96804446)
            CFrameMon = CFrame.new(-2216.188232421875, 82.884521484375, -12869.2939453125)
        elseif (MyLevel >= 2300 and MyLevel <= 2324) or SelectMonster == "Cocoa Warrior" then
            Mon = "Cocoa Warrior"
            LevelQuest = 1
            NameQuest = "ChocQuest1"
            NameMon = "Cocoa Warrior"
            CFrameQuest = CFrame.new(233.22836303710938, 29.876001358032227, -12201.2333984375)
            CFrameMon = CFrame.new(-21.55328369140625, 80.57499694824219, -12352.3876953125)
        elseif (MyLevel >= 2325 and MyLevel <= 2349) or SelectMonster == "Chocolate Bar Battler" then
            Mon = "Chocolate Bar Battler"
            LevelQuest = 2
            NameQuest = "ChocQuest1"
            NameMon = "Chocolate Bar Battler"
            CFrameQuest = CFrame.new(233.22836303710938, 29.876001358032227, -12201.2333984375)
            CFrameMon = CFrame.new(582.590576171875, 77.18809509277344, -12463.162109375)
        elseif (MyLevel >= 2350 and MyLevel <= 2374) or SelectMonster == "Sweet Thief" then
            Mon = "Sweet Thief"
            LevelQuest = 1
            NameQuest = "ChocQuest2"
            NameMon = "Sweet Thief"
            CFrameQuest = CFrame.new(150.5066375732422, 30.693693161010742, -12774.5029296875)
            CFrameMon = CFrame.new(165.1884765625, 76.05885314941406, -12600.8369140625)
        elseif (MyLevel >= 2375 and MyLevel <= 2399) or SelectMonster == "Candy Rebel" then
            Mon = "Candy Rebel"
            LevelQuest = 2
            NameQuest = "ChocQuest2"
            NameMon = "Candy Rebel"
            CFrameQuest = CFrame.new(150.5066375732422, 30.693693161010742, -12774.5029296875)
            CFrameMon = CFrame.new(134.86563110351562, 77.2476806640625, -12876.5478515625)
        elseif (MyLevel >= 2400 and MyLevel <= 2424) or SelectMonster == "Candy Pirate" then
            Mon = "Candy Pirate"
            LevelQuest = 1
            NameQuest = "CandyQuest1"
            NameMon = "Candy Pirate"
            CFrameQuest = CFrame.new(-1150.0400390625, 20.378934860229492, -14446.3349609375)
            CFrameMon = CFrame.new(-1310.5003662109375, 26.016523361206055, -14562.404296875)
        elseif (MyLevel >= 2425 and MyLevel <= 2449) or SelectMonster == "Snow Demon" then
            Mon = "Snow Demon"
            LevelQuest = 2
            NameQuest = "CandyQuest1"
            NameMon = "Snow Demon"
            CFrameQuest = CFrame.new(-1150.0400390625, 20.378934860229492, -14446.3349609375)
            CFrameMon = CFrame.new(-880.2006225585938, 71.24776458740234, -14538.609375)
        elseif (MyLevel >= 2450 and MyLevel <= 2474) or SelectMonster == "Isle Outlaw" then
            Mon = "Isle Outlaw"
            LevelQuest = 1
            NameQuest = "TikiQuest1"
            NameMon = "Isle Outlaw"
            CFrameQuest = CFrame.new(-16547.748046875, 61.13533401489258, -173.41360473632812)
            CFrameMon = CFrame.new(-16442.814453125, 116.13899993896484, -264.4637756347656)
        elseif (MyLevel >= 2475 and MyLevel <= 2524) or SelectMonster == "Island Boy" then
            Mon = "Island Boy"
            LevelQuest = 2
            NameQuest = "TikiQuest1"
            NameMon = "Island Boy"
            CFrameQuest = CFrame.new(-16547.748046875, 61.13533401489258, -173.41360473632812)
            CFrameMon = CFrame.new(-16901.26171875, 84.06756591796875, -192.88906860351562)
        elseif (MyLevel >= 2525 and MyLevel <= 2550) or SelectMonster == "Isle Champion" then
            Mon = "Isle Champion"
            LevelQuest = 2
            NameQuest = "TikiQuest2"
            NameMon = "Isle Champion"
            CFrameQuest = CFrame.new(-16539.078125, 55.68632888793945, 1051.5738525390625)
            CFrameMon = CFrame.new(-16641.6796875, 235.7825469970703, 1031.282958984375)
            elseif (MyLevel >= 2550 and MyLevel <= 2574) or SelectMonster == "Serpent Hunter" then
            Mon = "Serpent Hunter"
            LevelQuest = 1
            NameQuest = "TikiQuest3"
            NameMon = "Serpent Hunter"
            CFrameQuest = CFrame.new(-16665.1914, 104.596405, 1579.69434, 0.951068401, -0, -0.308980465, 0, 1, -0, 0.308980465, 0, 0.951068401)
            CFrameMon = CFrame.new(-16521.0625, 106.09285, 1488.78467, 0.469467044, 0, 0.882950008, 0, 1, 0, -0.882950008, 0, 0.469467044)
           elseif MyLevel >= 2575 or SelectMonster == "Skull Slayer" then
            Mon = "Skull Slayer"
            LevelQuest = 2
            NameQuest = "TikiQuest3"
            NameMon = "Skull Slayer"
            CFrameQuest = CFrame.new(-16665.1914, 104.596405, 1579.69434, 0.951068401, -0, -0.308980465, 0, 1, -0, 0.308980465, 0, 0.951068401)
            CFrameMon = CFrame.new(-16855.043, 122.457253, 1478.15308, -0.999392271, 0, -0.0348687991, 0, 1, 0, 0.0348687991, 0, -0.999392271)

        end
    end
end
spawn(function()
    while task.wait() do
        pcall(function()
            if _G.AutoFarm or _G.AutoNear or _G.AutoFarmFruits or _G.FarmBone or _G.AutoFarmMaterial then
                if not game:GetService("Players").LocalPlayer.Character.HumanoidRootPart:FindFirstChild("BodyClip") then
                    local Noclip = Instance.new("BodyVelocity")
                    Noclip.Name = "BodyClip"
                    Noclip.Parent = game:GetService("Players").LocalPlayer.Character.HumanoidRootPart
                    Noclip.MaxForce = Vector3.new(100000,100000,100000)
                    Noclip.Velocity = Vector3.new(0,0,0)
                end
            else
                if game:GetService("Players").LocalPlayer.Character.HumanoidRootPart:FindFirstChild("BodyClip") then
                    game:GetService("Players").LocalPlayer.Character.HumanoidRootPart:FindFirstChild("BodyClip"):Destroy()
                end
            end
        end)
    end
end)

spawn(function()
    pcall(function()
        game:GetService("RunService").Stepped:Connect(function()
            if _G.AutoFarm or _G.AutoNear or _G.AutoFarmFruits or _G.FarmBone or _G.AutoFarmMaterial then
                for i,v in pairs(game:GetService("Players").LocalPlayer.Character:GetDescendants()) do
                    if v:IsA("BasePart") then
                        v.CanCollide = false
                    end
                end
            end
        end)
    end)
end)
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
    Size = UDim2.new(0, 130, 0, 14), Position = UDim2.new(0, 16, 0, 29), BackgroundTransparency = 1, Text = "Blox Fruits",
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

--// ---------- AIMBOT (skill aim: your skills fly at the target) ----------
local Aim = {Enabled = false, Head = false, ShowFOV = true}
local mouse = player:GetMouse()
local aimPart, aimPos = nil, nil

local fovFrame = new("Frame", {
    Name = "OG_FOV", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0),
    Size = UDim2.new(0, 300, 0, 300), BackgroundTransparency = 1, Visible = false,
}, sg)
corner(fovFrame, 1000)
stroke(fovFrame, THEME.ACCENT, 1.5)

track(RunService.RenderStepped:Connect(function()
    local d = Config.AimFOV * 2
    fovFrame.Size = UDim2.new(0, d, 0, d)
    fovFrame.Visible = Aim.Enabled and Aim.ShowFOV
    aimPart, aimPos = nil, nil
    if not Aim.Enabled then return end
    local camera = workspace.CurrentCamera
    if not camera then return end
    local r = myRoot()
    local center = camera.ViewportSize / 2
    local bestD = Config.AimFOV
    for _, p in ipairs(otherPlayers()) do
        local ch = p.Character
        local part = (Aim.Head and ch:FindFirstChild("Head")) or ch.HumanoidRootPart
        local sp, onScreen = camera:WorldToViewportPoint(part.Position)
        if onScreen and (not r or (r.Position - part.Position).Magnitude <= Config.AimRange) then
            local dist = (Vector2.new(sp.X, sp.Y) - center).Magnitude
            if dist < bestD then
                bestD = dist
                aimPart = part
            end
        end
    end
    if aimPart then aimPos = aimPart.Position + aimPart.AssemblyLinearVelocity * Config.AimPrediction end
end))

-- redirect what the game reads from Mouse.Hit / Mouse.Target (needs hookmetamethod)
local hooked = false
if hookmetamethod and newcclosure and checkcaller then
    hooked = pcall(function()
        local old
        old = hookmetamethod(game, "__index", newcclosure(function(self, key)
            if hubAlive and aimPos and self == mouse and not checkcaller() then
                if key == "Hit" then return CFrame.new(aimPos) end
                if key == "Target" then return aimPart end
            end
            return old(self, key)
        end))
    end)
end

--// ---------- AUTO MOVES (presses your skill keys on the nearest player) ----------
local Moves = {Enabled = false, Keys = {Z = true, X = true, C = true, V = false, F = false}}
local moveOrder = {"Z", "X", "C", "V", "F"}
local moveIdx = 0
task.spawn(function()
    while hubAlive do
        task.wait(math.max(Config.MoveDelay, 0.1))
        if Moves.Enabled and myRoot() and nearestPlayer(Config.MoveRange) and not UIS:GetFocusedTextBox() then
            for _ = 1, #moveOrder do
                moveIdx = moveIdx % #moveOrder + 1
                local k = moveOrder[moveIdx]
                if Moves.Keys[k] then
                    pcall(function()
                        local code = Enum.KeyCode[k]
                        VIM:SendKeyEvent(true, code, false, game)
                        task.wait(0.05)
                        VIM:SendKeyEvent(false, code, false, game)
                    end)
                    break
                end
            end
        end
    end
end)


--// ---------- AUTO FARM (uses the Ather Hub functions above) ----------
_G.AutoFarm = false
_G.WeaponType = "Melee"
task.spawn(function()
    while hubAlive and task.wait(0.5) do
        pcall(function()
            local function find(container)
                for _, v in ipairs(container:GetChildren()) do
                    if v:IsA("Tool") and v.ToolTip == _G.WeaponType then return v.Name end
                end
            end
            local n = find(player.Backpack) or (player.Character and find(player.Character))
            if n then _G.SelectWeapon = n end
        end)
    end
end)

task.spawn(function()
    while hubAlive and task.wait() do
        if _G.AutoFarm then
            pcall(function()
                local Quest = player.PlayerGui.Main.Quest
                CheckQuest()
                local title = Quest.Container.QuestTitle.Title.Text
                if Quest.Visible and not string.find(title, NameMon) then
                    StartBring = false
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("AbandonQuest")
                end
                if not Quest.Visible then
                    StartBring = false
                    topos(CFrameQuest)
                    local r = myRoot()
                    if r and (r.Position - CFrameQuest.Position).Magnitude <= 20 then
                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("StartQuest", NameQuest, LevelQuest)
                    end
                else
                    local mob
                    for _, v in ipairs(workspace.Enemies:GetChildren()) do
                        local h = v:FindFirstChild("Humanoid")
                        if v.Name == Mon and h and h.Health > 0 and v:FindFirstChild("HumanoidRootPart") then
                            mob = v
                            break
                        end
                    end
                    if mob then
                        repeat
                            task.wait()
                            EquipWeapon(_G.SelectWeapon)
                            if _G.AutoHaki then AutoHaki() end
                            topos(mob.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                            mob.HumanoidRootPart.CanCollide = false
                            mob.Humanoid.WalkSpeed = 0
                            if mob:FindFirstChild("Head") then mob.Head.CanCollide = false end
                            mob.HumanoidRootPart.Size = Vector3.new(70, 70, 70)
                            StartBring = true
                            MonFarm = mob.Name
                            if _G.BringMob then BringMob(mob.Name) end
                            Click()
                        until not hubAlive or not _G.AutoFarm or mob.Humanoid.Health <= 0 or not mob.Parent or not Quest.Visible
                    else
                        StartBring = false
                        if CFrameMon.Position.Magnitude >= 1 then topos(CFrameMon) end
                    end
                end
            end)
        end
    end
end)

--// ---------- build pages ----------
local grpMain = sideGroup("Main")
local farmPage = addTab("Farm", grpMain, "🌾")
local combatPage = addTab("Combat", grpMain, "⚔️")
local grpExtras = sideGroup("Extras")
local espPage = addTab("ESP", grpExtras, "👁️")
local camPage = addTab("Camlock", grpExtras, "ring")
local settingsPage = addTab("Settings", grpExtras, "⚙️")

local function cfgSlider(page, label, desc, key, min, max, step)
    sliderRow(page, label, desc, function() return Config[key] end, function(v) Config[key] = v end, min, max, step)
end

-- FARM
section(farmPage, "Auto farm")
switchRow(farmPage, "Auto Farm Level", false, function(v)
    _G.AutoFarm = v
    if not v then pcall(stopTeleport) end
end, "takes quests and kills mobs for your level")
switchRow(farmPage, "Fast Attack", _G.FastAttack, function(v) _G.FastAttack = v end, "attacks faster with your equipped weapon")
switchRow(farmPage, "Bring Mobs", _G.BringMob, function(v) _G.BringMob = v end, "pulls nearby mobs to you")
switchRow(farmPage, "Auto Haki", _G.AutoHaki, function(v) _G.AutoHaki = v end, "turns on Buso Haki")
section(farmPage, "Weapon type")
buttonRow(farmPage, {
    {"Melee", function() _G.WeaponType = "Melee" toast("Weapon: Melee") end},
    {"Sword", function() _G.WeaponType = "Sword" toast("Weapon: Sword") end},
})
buttonRow(farmPage, {
    {"Gun", function() _G.WeaponType = "Gun" toast("Weapon: Gun") end},
    {"Blox Fruit", function() _G.WeaponType = "Blox Fruit" toast("Weapon: Blox Fruit") end},
})

-- COMBAT
section(combatPage, "Aimbot (skill aim)")
switchRow(combatPage, "Aimbot", false, function(v)
    if v and not hooked then
        toast("Your executor can't do skill aim")
        return false
    end
    Aim.Enabled = v
end, "your skills fly at the player closest to your crosshair")
switchRow(combatPage, "Aim at head", Aim.Head, function(v) Aim.Head = v end, "off = aims at the body")
switchRow(combatPage, "Show FOV circle", Aim.ShowFOV, function(v) Aim.ShowFOV = v end, "the circle the aimbot searches in")
cfgSlider(combatPage, "FOV", "size of the search circle", "AimFOV", 20, 500, 5)
cfgSlider(combatPage, "Aim Range", "ignore players farther than this", "AimRange", 20, 1000, 10)
cfgSlider(combatPage, "Prediction", "leads moving targets", "AimPrediction", 0, 0.4, 0.01)

section(combatPage, "Auto moves")
switchRow(combatPage, "Auto Moves", false, function(v) Moves.Enabled = v end, "presses your skills when a player is close")
for _, k in ipairs(moveOrder) do
    switchRow(combatPage, "Use " .. k, Moves.Keys[k], function(v) Moves.Keys[k] = v end, "press " .. k .. " as part of the loop")
end
cfgSlider(combatPage, "Move Delay", "seconds between skills", "MoveDelay", 0.2, 5, 0.1)
cfgSlider(combatPage, "Move Range", "only fire when a player is this close", "MoveRange", 5, 300, 5)

-- ESP
section(espPage, "Player ESP")
switchRow(espPage, "ESP", false, function(v)
    ESP.Enabled = v
    if not v then clearESP() end
end, "shows players through walls")
switchRow(espPage, "Nearest only", ESP.NearestOnly, function(v) ESP.NearestOnly = v end, "only the closest player")
switchRow(espPage, "Highlight", ESP.Highlight, function(v) ESP.Highlight = v end, "outline and fill")
switchRow(espPage, "Names", ESP.Names, function(v) ESP.Names = v end, "name above the player")
switchRow(espPage, "Distance", ESP.Distance, function(v) ESP.Distance = v end, "how far away they are")
switchRow(espPage, "Health", ESP.Health, function(v) ESP.Health = v end, "their current HP")

-- CAMLOCK
section(camPage, "Camlock")
local camSwitch
local camFloat

-- floating on-screen button: appears when camlock turns ON, tap it to turn camlock OFF (drag to move)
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
                    if not fd.moved then camSwitch.toggle() end -- tap = turn camlock off
                end
            end)
        end
    end)
end

camSwitch = switchRow(camPage, "Camlock", false, function(v)
    Cam.Enabled = v
    Cam.Target = nil
    if v then showCamFloat() else hideCamFloat() end
end, "locks onto the nearest player")
keyRow(camPage, "Keybind", "turns camlock on and off", function() return Cam.Key end, function(k) Cam.Key = k end)
cfgSlider(camPage, "Prediction", "leads moving targets", "CamPrediction", 0, 0.5, 0.01)
cfgSlider(camPage, "Max Distance", "ignore players farther than this", "CamMaxDist", 10, 500, 5)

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
    _G.AutoFarm = false
    pcall(stopTeleport)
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
        camSwitch.toggle()
    end
end))

selectTab("Farm")
