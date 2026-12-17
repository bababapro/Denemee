-- Yeni Kryvex UI
local library
local success, err = pcall(function()
    library = loadstring(game:HttpGet("https://raw.githubusercontent.com/SynioxStudios/UI/refs/heads/main/Kryvex%20UI.txt", true))()
end)

if not success or not library then
    warn("GUI yüklenemedi:", err)
    return
end

local LocalPlayer = game.Players.LocalPlayer
local displayName = LocalPlayer.DisplayName

local window = library:AddWindow("Virex Public | Muscle Legends || HI - ".. displayName, {
    title_bar = {
        Color3.fromRGB(185, 18, 18),
        Color3.fromRGB(120, 10, 10),
        Color3.fromRGB(60, 5, 5)
    },
    title_bar_transparency = 0.05,
    background = {
        Color3.fromRGB(20, 5, 5),
        Color3.fromRGB(30, 8, 8),
        Color3.fromRGB(40, 12, 12)
    },
    background_transparency = 0.05,
    main_color = Color3.fromRGB(230, 40, 40),
    min_size = Vector2.new(505, 350),
    can_resize = true
})

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local StarterGui = game:GetService("StarterGui")

local function safeParent(obj, parent)
    if obj and parent and obj.Parent ~= parent then
        pcall(function() obj.Parent = parent end)
    end
end

local function formatNumber(num)
    if num >= 1e18 then return string.format("%.2fQi", num/1e18)
    elseif num >= 1e15 then return string.format("%.2fQa", num/1e15)
    elseif num >= 1e12 then return string.format("%.2fT", num/1e12)
    elseif num >= 1e9 then return string.format("%.2fB", num/1e9)
    elseif num >= 1e6 then return string.format("%.2fM", num/1e6)
    elseif num >= 1e3 then return string.format("%.2fK", num/1e3)
    else return string.format("%.0f", num) end
end

-- ==================== HOME ====================
local Home = window:AddTab("Home")

local function getGreeting()
    local hour = tonumber(os.date("%H"))
    if hour < 12 then return "Good Morning"
    elseif hour < 18 then return "Good Afternoon"
    else return "Good Night" end
end

local function getExecutor()
    if identifyexecutor then return identifyexecutor()
    elseif syn then return "Synapse"
    elseif KRNL_LOADED then return "KRNL"
    elseif fluxus then return "Fluxus"
    else return "Unknown" end
end

local startTime = tick()

local greetingLabel = Home:AddLabel(getGreeting() .. ", " .. displayName)
greetingLabel.TextColor3 = Color3.fromRGB(255, 80, 80)

Home:AddLabel("👤 Display Name: " .. displayName)
Home:AddLabel("🆔 Username: " .. LocalPlayer.Name)
Home:AddLabel("🕐 Current Time: " .. os.date("%H:%M:%S"))
Home:AddLabel("💻 Executor: " .. getExecutor())
Home:AddLabel("📦 Version: 4.2")

local playtimeLabel = Home:AddLabel("⏱ Session Time: 00:00:00")
playtimeLabel.TextColor3 = Color3.fromRGB(255, 120, 120)

task.spawn(function()
    while task.wait(1) do
        local elapsed = math.floor(tick() - startTime)
        local h = math.floor(elapsed / 3600)
        local m = math.floor((elapsed % 3600) / 60)
        local s = elapsed % 60
        playtimeLabel.Text = string.format("⏱ Session Time: %02d:%02d:%02d", h, m, s)
    end
end)

-- ==================== MAIN ====================
local Main = window:AddTab("Main")
Main:AddLabel("Tools Farm")

local repsPerTick = 1
Main:AddTextBox("🚀 Thread Speed", function(value)
    local num = tonumber(value)
    repsPerTick = (num and num > 0) and math.floor(num) or 1
end, {placeholder = "Enter Amount (Default: 1)"})

_G.repToggle = false
Main:AddSwitch("💪 Auto Farm (Equip Any tool)", function(state)
    _G.repToggle = state
    task.spawn(function()
        while _G.repToggle do
            local event = LocalPlayer:FindFirstChild("muscleEvent")
            if event then
                for i = 1, repsPerTick do
                    if not _G.repToggle then break end
                    pcall(function() event:FireServer("rep") end)
                end
            end
            task.wait(0.01)
        end
    end)
end)

local function manageTool(toolName)
    task.spawn(function()
        while _G[toolName.."On"] do
            local character = LocalPlayer.Character
            if character and character.Parent then
                local tool = LocalPlayer.Backpack:FindFirstChild(toolName) or character:FindFirstChild(toolName)
                if tool then
                    safeParent(tool, character)
                    local event = LocalPlayer:FindFirstChild("muscleEvent")
                    if event then
                        for i = 1, repsPerTick do
                            if not _G[toolName.."On"] then break end
                            pcall(function() event:FireServer("rep") end)
                        end
                    else
                        pcall(function() tool:Activate() end)
                    end
                end
            end
            task.wait(0.01)
        end
    end)
end

Main:AddSwitch("🏋️ Weight", function(bool) _G.WeightOn = bool if bool then manageTool("Weight") end end)
Main:AddSwitch("💪 Pushups", function(bool) _G.PushupsOn = bool if bool then manageTool("Pushups") end end)
Main:AddSwitch("🤸 Handstands", function(bool) _G.HandstandsOn = bool if bool then manageTool("Handstands") end end)
Main:AddSwitch("🧘 Situps", function(bool) _G.SitupsOn = bool if bool then manageTool("Situps") end end)

Main:AddLabel("----------------------------")
Main:AddLabel("⚡ OP Tools")

local function manageToolCombo(toolName)
    task.spawn(function()
        while _G[toolName.."On"] do
            local character = LocalPlayer.Character
            if character and character.Parent then
                local punch = LocalPlayer.Backpack:FindFirstChild("Punch") or character:FindFirstChild("Punch")
                local tool = LocalPlayer.Backpack:FindFirstChild(toolName) or character:FindFirstChild(toolName)
                if punch then
                    safeParent(punch, character)
                    if punch:FindFirstChild("attackTime") then punch.attackTime.Value = 0 end
                    pcall(function() punch:Activate() end)
                end
                if tool then
                    safeParent(tool, character)
                    local event = LocalPlayer:FindFirstChild("muscleEvent")
                    if event then pcall(function() event:FireServer("rep") end) end
                    pcall(function() tool:Activate() end)
                end
            end
            task.wait(0.01)
        end
    end)
end

Main:AddSwitch("🏋️ Weight + 🥊 Punch", function(bool) _G.WeightOn = bool if bool then manageToolCombo("Weight") end end)
Main:AddSwitch("💪 Pushups + 🥊 Punch", function(bool) _G.PushupsOn = bool if bool then manageToolCombo("Pushups") end end)
Main:AddSwitch("🤸 Handstand + 🥊 Punch", function(bool) _G.HandstandOn = bool if bool then manageToolCombo("Handstand") end end)
Main:AddSwitch("🧘 Situps + 🥊 Punch", function(bool) _G.SitupsOn = bool if bool then manageToolCombo("Situps") end end)

Main:AddLabel("----------------------------")
Main:AddLabel("💨 Treadmill Farm")

local Locations = {
    {name = "🏭 Industrial Treadmill +20 xp", pos = Vector3.new(-4989.90, 81.62, 5414.85)},
    {name = "🌿 Jungle Treadmill +8 xp", pos = Vector3.new(-8131.86, 25.77, 2818.17)},
    {name = "🔱 Legends Treadmill +7 xp", pos = Vector3.new(4365.82, 997.14, -3632.9)},
    {name = "✨ Mythical Treadmill +6 xp", pos = Vector3.new(2661.67, 19.41, 932.09)},
    {name = "🏠 Spawn Treadmill +5 xp", pos = Vector3.new(-230.43, 8.16, -102.18)},
    {name = "👟 Tiny Treadmill +1 xp", pos = Vector3.new(55.64, 5.16, 1947.60)}
}

local posLockConnection = nil
local function lockAndSimulate(targetCFrame)
    if posLockConnection then posLockConnection:Disconnect() end
    posLockConnection = RunService.Heartbeat:Connect(function()
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp and hrp.Parent then
            hrp.CFrame = targetCFrame
            VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.W, false, game)
        end
    end)
end

local function stopAll()
    if posLockConnection then
        posLockConnection:Disconnect()
        posLockConnection = nil
    end
    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.W, false, game)
end

for _, loc in ipairs(Locations) do
    Main:AddSwitch(loc.name, function(bool)
        if bool then
            local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                hrp.CFrame = CFrame.new(loc.pos + Vector3.new(0, 3, 0))
                task.wait(0.3)
                lockAndSimulate(hrp.CFrame)
            end
        else
            stopAll()
        end
    end)
end

Main:AddLabel("----------------------------")
Main:AddLabel("💢 Brawl")

Main:AddSwitch("🏆 Auto Join Brawl", function(state)
    _G.autoBrawl = state
    task.spawn(function()
        while _G.autoBrawl do
            pcall(function() ReplicatedStorage.rEvents.brawlEvent:FireServer("joinBrawl") end)
            task.wait(5)
        end
    end)
end)

Main:AddSwitch("🛡️ God Mode", function(state)
    _G.godModeToggleFarm = state
    if state then
        task.spawn(function()
            while _G.godModeToggleFarm do
                pcall(function() ReplicatedStorage.rEvents.brawlEvent:FireServer("joinBrawl") end)
                task.wait()
            end
        end)
    end
end)

Main:AddSwitch("⚔️ Auto Win Brawl", function(state)
    _G.autoWinBrawl = state
    if state then
        task.spawn(function()
            while _G.autoWinBrawl do
                local char = LocalPlayer.Character
                if char and char.Parent then
                    local punch = LocalPlayer.Backpack:FindFirstChild("Punch") or char:FindFirstChild("Punch")
                    if punch then
                        safeParent(punch, char)
                        if punch:FindFirstChild("attackTime") then punch.attackTime.Value = 0 end
                        pcall(function() punch:Activate() end)
                    end
                    local rHand = char:FindFirstChild("RightHand")
                    local lHand = char:FindFirstChild("LeftHand")
                    if rHand and lHand then
                        for _, target in ipairs(Players:GetPlayers()) do
                            if target ~= LocalPlayer and target.Character then
                                local root = target.Character:FindFirstChild("HumanoidRootPart")
                                if root then
                                    pcall(function()
                                        firetouchinterest(rHand, root, 1)
                                        firetouchinterest(lHand, root, 1)
                                        firetouchinterest(rHand, root, 0)
                                        firetouchinterest(lHand, root, 0)
                                    end)
                                end
                            end
                        end
                    end
                end
                task.wait()
            end
        end)
    end
end)

Main:AddLabel("----------------------------")
Main:AddLabel("🏋️ GYM FARM")

local function pressEKey()
    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
    task.wait(0.05)
    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
end

local function createGymFarm(folder, toggleName, cframeValue, eventName)
    local active = false
    folder:AddSwitch(toggleName, function(bool)
        active = bool
        if bool then
            task.spawn(function()
                while active do
                    local character = LocalPlayer.Character
                    local root = character and character:FindFirstChild("HumanoidRootPart")
                    if root and root.Parent then
                        if (root.Position - cframeValue.Position).Magnitude > 5 then
                            root.CFrame = cframeValue
                            task.wait(0.3)
                            pressEKey()
                        end
                        local event = LocalPlayer:FindFirstChild("muscleEvent")
                        if event then pcall(function() event:FireServer(eventName) end) end
                    end
                    task.wait(0.05)
                end
            end)
        end
    end)
end

local IndustrialFolder = Main:AddFolder("⚙️ Industrial Gym")
createGymFarm(IndustrialFolder, "⚙️ Auto Industrial Bar Lift", CFrame.new(-5492.24, 81.82, 4644.04), "rep")
createGymFarm(IndustrialFolder, "🏋️ Auto Industrial Bench", CFrame.new(-5014.39, 111.46, 4462.90), "rep")
createGymFarm(IndustrialFolder, "🦵 Auto Industrial Squat", CFrame.new(-5216.36, 90.17, 5420.08), "rep")
createGymFarm(IndustrialFolder, "💢 Auto Industrial Boulder", CFrame.new(-5452.94, 84.47, 5232.03), "rep")

local JungleFolder = Main:AddFolder("🌴 Jungle Gym")
createGymFarm(JungleFolder, "🏋️ Auto Jungle Lift", CFrame.new(-8652.85, 45.22, 2088.99), "rep")
createGymFarm(JungleFolder, "💪 Auto Jungle Bench Press", CFrame.new(-8173.23, 83.82, 1907.40), "rep")
createGymFarm(JungleFolder, "🦵 Auto Jungle Squat", CFrame.new(-8377.55, 48.71, 2864.90), "rep")
createGymFarm(JungleFolder, "🗿 Auto Jungle Boulder", CFrame.new(-8614.81, 51.90, 2677.37), "rep")

local MuscleKingFolder = Main:AddFolder("👑 Muscle King")
createGymFarm(MuscleKingFolder, "🏋️ Auto Muscle King Lift", CFrame.new(-8774.03, 52.15, -5664.10), "rep")
createGymFarm(MuscleKingFolder, "💪 Auto Muscle King Bench Press", CFrame.new(-8589.43, 58.00, -6044.57), "rep")
createGymFarm(MuscleKingFolder, "🦵 Auto Muscle King Squat", CFrame.new(-8759.62, 46.50, -6041.16), "rep")
createGymFarm(MuscleKingFolder, "🗿 Auto Muscle King Boulder", CFrame.new(-8942.97, 60.71, -5692.74), "rep")

local LegendsFolder = Main:AddFolder("🌟 Legends Gym")
createGymFarm(LegendsFolder, "🏋️ Auto Legends Lift", CFrame.new(4532.02, 1025.80, -4002.15), "rep")
createGymFarm(LegendsFolder, "💪 Auto Legends Bench Press", CFrame.new(4109.20, 1035.67, -3802.88), "rep")
createGymFarm(LegendsFolder, "🦵 Auto Legends Squat", CFrame.new(4438.74, 1021.38, -4058.46), "rep")
createGymFarm(LegendsFolder, "🗿 Auto Legends Boulder", CFrame.new(4188.75, 1019.85, -3905.19), "rep")

local MythicalFolder = Main:AddFolder("🔮 Mythical Gym")
createGymFarm(MythicalFolder, "🏋️ Auto Mythical Lift", CFrame.new(2486.75, 31.91, 847.89), "rep")
createGymFarm(MythicalFolder, "💪 Auto Mythical Bench Press", CFrame.new(2370.74, 57.09, 1243.37), "rep")
createGymFarm(MythicalFolder, "🗿 Auto Mythical Boulder", CFrame.new(2667.31, 58.88, 1202.46), "rep")

local FrostFolder = Main:AddFolder("❄️ Frost Gym")
createGymFarm(FrostFolder, "🏋️ Auto Frost Lift", CFrame.new(-2917.62, 42.60, -211.29), "rep")
createGymFarm(FrostFolder, "💪 Auto Frost Bench Press", CFrame.new(-3022.97, 41.31, -197.51), "rep")
createGymFarm(FrostFolder, "🦵 Auto Frost Squat", CFrame.new(-2720.66, 27.85, -590.72), "rep")

-- ==================== REBIRTH ====================
local RebirthFolder = Main:AddFolder("🔄 Rebirth System")

local targetRebirthValue = 10
RebirthFolder:AddTextBox("🔢 Rebirth Target", function(text)
    local newValue = tonumber(text)
    if newValue and newValue > 0 then
        targetRebirthValue = newValue
    end
end)

local infiniteSwitch
local targetSwitch = RebirthFolder:AddSwitch("🔄 Auto Rebirth Target", function(bool)
    _G.targetRebirthActive = bool
    if bool then
        if _G.infiniteRebirthActive and infiniteSwitch then
            infiniteSwitch:Set(false)
            _G.infiniteRebirthActive = false
        end
        task.spawn(function()
            while _G.targetRebirthActive do
                local current = LocalPlayer.leaderstats and LocalPlayer.leaderstats.Rebirths and LocalPlayer.leaderstats.Rebirths.Value or 0
                if current >= targetRebirthValue then
                    targetSwitch:Set(false)
                    _G.targetRebirthActive = false
                    break
                end
                pcall(function() ReplicatedStorage.rEvents.rebirthRemote:InvokeServer("rebirthRequest") end)
                task.wait(0.1)
            end
        end)
    end
end)

infiniteSwitch = RebirthFolder:AddSwitch("♾️ Auto Rebirth (Infinite)", function(bool)
    _G.infiniteRebirthActive = bool
    if bool then
        if _G.targetRebirthActive and targetSwitch then
            targetSwitch:Set(false)
            _G.targetRebirthActive = false
        end
        task.spawn(function()
            while _G.infiniteRebirthActive do
                pcall(function() ReplicatedStorage.rEvents.rebirthRemote:InvokeServer("rebirthRequest") end)
                task.wait(0.1)
            end
        end)
    end
end)

RebirthFolder:AddSwitch("📏 Auto Size 1", function(bool)
    _G.autoSizeActive = bool
    if bool then
        task.spawn(function()
            while _G.autoSizeActive do
                pcall(function() ReplicatedStorage.rEvents.changeSpeedSizeRemote:InvokeServer("changeSize", 1) end)
                task.wait()
            end
        end)
    end
end)

RebirthFolder:AddSwitch("📏 Auto Size 2", function(bool)
    _G.autoSizeActive2 = bool
    if bool then
        task.spawn(function()
            while _G.autoSizeActive2 do
                pcall(function() ReplicatedStorage.rEvents.changeSpeedSizeRemote:InvokeServer("changeSize", 2) end)
                task.wait()
            end
        end)
    end
end)

-- ==================== BOSS ====================
local Boss = window:AddTab("Boss")

Boss:AddLabel("👹 Boss Farm")
local StatusLabel = Boss:AddLabel("Boss Status: Waiting to Spawn...")
local BossLabel = Boss:AddLabel("Boss Health: None")
local HealthLabel = Boss:AddLabel("Boss Health %: 0%")
local DamageLabel = Boss:AddLabel("Your Damage: 0")

Boss:AddSwitch("⚔️ Auto Kill Boss", function(state)
    -- Normal boss (eski sistem)
end)

Boss:AddSwitch("🎁 Auto Collect Chest", function(state)
    -- Normal chest
end)

Boss:AddLabel("----------------------------")
Boss:AddLabel("🎄 Christmas Boss Farming")

local christmasBosses = {
    "Cookie Crusher",
    "Frostfang Yeti",
    "Peppermint Commander",
    "Krampus Warlord",
    "North Star Titan"
}

local selectedChristmasBoss = nil
local christmasBossActive = false
local autoCollectChest = false

local christmasDropdown = Boss:AddDropdown("🎄 Select Christmas Boss", function(choice)
    selectedChristmasBoss = choice
end)

for _, name in ipairs(christmasBosses) do
    christmasDropdown:Add(name)
end

Boss:AddButton("🗑 Clear List", function()
    selectedChristmasBoss = nil
end)

Boss:AddSwitch("⚔️ Auto Kill Christmas Boss", function(state)
    christmasBossActive = state
    if state and selectedChristmasBoss then
        task.spawn(function()
            while christmasBossActive do
                local character = LocalPlayer.Character
                local root = character and character:FindFirstChild("HumanoidRootPart")
                local humanoid = character and character:FindFirstChildOfClass("Humanoid")

                if root and humanoid and humanoid.Health > 0 then
                    local foundBoss = nil
                    local bossRoot = nil

                    -- Sadece seçilen boss’u ara
                    for _, model in ipairs(workspace:GetDescendants()) do
                        if model:IsA("Model") and (model.Name == selectedChristmasBoss or model.Name:find(selectedChristmasBoss)) then
                            foundBoss = model
                            bossRoot = model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart")
                            break
                        end
                    end

                    if foundBoss and bossRoot then
                        -- Boss’un içine sabitle
                        root.CFrame = CFrame.new(bossRoot.Position + Vector3.new(0, 1.5, 0))

                        -- Durmadan yumruk at
                        local punch = LocalPlayer.Backpack:FindFirstChild("Punch") or character:FindFirstChild("Punch")
                        if punch then
                            safeParent(punch, character)
                            if punch:FindFirstChild("attackTime") then
                                punch.attackTime.Value = 0
                            end
                            pcall(function() punch:Activate() end)
                        end

                        pcall(function()
                            LocalPlayer.muscleEvent:FireServer("punch", "leftHand")
                            LocalPlayer.muscleEvent:FireServer("punch", "rightHand")
                        end)

                        -- Can göster
                        local stats = foundBoss:FindFirstChild("stats")
                        local health = stats and stats:FindFirstChild("Health")
                        local maxHealth = stats and stats:FindFirstChild("MaxHealth")
                        if health and maxHealth then
                            BossLabel.Text = "Boss Health: " .. formatNumber(health.Value) .. " / " .. formatNumber(maxHealth.Value)
                            local percent = math.floor((health.Value / maxHealth.Value) * 100)
                            HealthLabel.Text = "Boss Health %: " .. percent .. "%"
                        end

                        StatusLabel.Text = "Status: Fighting " .. selectedChristmasBoss
                    else
                        StatusLabel.Text = "Status: Waiting for " .. selectedChristmasBoss
                    end

                    -- Sandık toplama
                    if autoCollectChest then
                        for _, obj in ipairs(workspace:GetDescendants()) do
                            if obj:IsA("Model") and (obj.Name:lower():find("chest") or obj.Name:lower():find("reward") or obj.Name:lower():find("crate") or obj.Name:lower():find("present")) then
                                local chestPart = obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")
                                if chestPart then
                                    root.CFrame = CFrame.new(chestPart.Position + Vector3.new(0, 2, 0))
                                    task.wait(0.3)
                                    pcall(function()
                                        firetouchinterest(root, chestPart, 1)
                                        firetouchinterest(root, chestPart, 0)
                                    end)
                                    pcall(function()
                                        local prompt = obj:FindFirstChildWhichIsA("ProximityPrompt")
                                        if prompt then fireproximityprompt(prompt) end
                                    end)
                                end
                            end
                        end
                    end
                end

                task.wait(0.03)
            end
        end)
    else
        StatusLabel.Text = "Status: Disabled"
    end
end)

Boss:AddSwitch("🎁 Auto Collect Christmas Chest", function(state)
    autoCollectChest = state
end)

-- ==================== CREDITS ====================
local credits = window:AddTab("Credits")

local devLabel = credits:AddLabel("DEVELOPER = WozzyLaco")
devLabel.TextColor3 = Color3.fromRGB(255, 60, 60)

credits:AddLabel("Thank you for using Virex Hub")

credits:AddButton("Discord Link", function()
    setclipboard("https://discord.gg/Rh3nJEFHd")
    StarterGui:SetCore("SendNotification", {Title = "Discord", Text = "Link copied!", Duration = 3})
end)

credits:AddLabel("You can write your requests on Discord")

local thanksRed = credits:AddLabel("Thanks for the help")
thanksRed.TextColor3 = Color3.fromRGB(255, 50, 50)

local helpers = credits:AddLabel("= RuLing Halis and Henne")
helpers.TextColor3 = Color3.fromRGB(255, 50, 50)

local bigTitle = credits:AddLabel("🚀 VIREX HUB V5 🚀")
pcall(function()
    bigTitle.TextSize = 25
    bigTitle.Font = Enum.Font.GothamBold
end)

task.spawn(function()
    while true do
        for i = 0, 1, 0.005 do
            bigTitle.TextColor3 = Color3.fromHSV(i, 1, 1)
            task.wait()
        end
    end
end)
