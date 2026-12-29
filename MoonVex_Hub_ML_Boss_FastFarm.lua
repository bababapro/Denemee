local Library = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/silencedevs/SilenceScripts/refs/heads/main/libraries/silenceui/loader.luau"
))()

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local window = Library:CreateWindow({
    Title = "MoonVex Hub V5 || By WozzyLaco || HI - " .. LocalPlayer.DisplayName,
    Logo = "rbxassetid://94146724824667",
    Folder = "MoonVexHub",
    ToggleKey = Enum.KeyCode.RightShift,
    Theme = "Dark",
    Accent = Color3.fromHex("FF0000"),
    Size = Vector2.new(860, 580),
    Quality = "Auto",
})

-- Compatibility layer:
-- Keeps the original script's AddLabel/AddSwitch/AddButton/AddTextBox/AddDropdown
-- calls while creating the controls with SilenceUI's Tab/Section API.

local function wrapSection(section, tab)
    local proxy = {}

    function proxy:AddLabel(text)
        local label = section:Label({Title = tostring(text or "")})
        local currentText = tostring(text or "")
        return setmetatable({}, {
            __index = function(_, key)
                if key == "Text" then return currentText end
                return nil
            end,
            __newindex = function(_, key, value)
                if key == "Text" then
                    currentText = tostring(value)
                    label:SetTitle(currentText)
                end
                -- TextColor3, TextSize and Font belonged to the old UI library.
                -- SilenceUI controls its own typography and theme.
            end,
        })
    end

    function proxy:AddSwitch(title, callback)
        return section:Switch({
            Title = tostring(title),
            Default = false,
            Callback = callback,
        })
    end

    function proxy:AddButton(title, callback)
        return section:Button({
            Title = tostring(title),
            Callback = callback,
        })
    end

    function proxy:AddTextBox(title, callback, options)
        options = options or {}
        return section:Textbox({
            Title = tostring(title),
            Placeholder = options.placeholder or options.Placeholder or "",
            Default = options.default or options.Default or "",
            Callback = callback,
        })
    end

    function proxy:AddDropdown(title, callback)
        local values = {}
        local dropdown = section:Dropdown({
            Title = tostring(title),
            Values = values,
            Placeholder = "Select an option",
            Callback = callback,
        })

        local dropdownProxy = {}
        function dropdownProxy:Add(value)
            table.insert(values, tostring(value))
            dropdown:Refresh(values)
        end
        function dropdownProxy:Clear()
            table.clear(values)
            dropdown:Refresh(values)
        end
        function dropdownProxy:Set(value)
            dropdown:Set(value)
        end
        return dropdownProxy
    end

    function proxy:AddFolder(title)
        return wrapSection(tab:Section({Title = tostring(title)}), tab)
    end

    return proxy
end

local LegacyWindow = {}

local tabIcons = {
    ["Home"] = "house",
    ["Farm"] = "dumbbell",
    ["Rebirths"] = "refresh-cw",
    ["Kill"] = "swords",
    ["Rock"] = "mountain",
    ["Boss"] = "skull",
    ["Fast Farming (Packs)"] = "zap",
    ["Pets"] = "paw-print",
    ["Stats"] = "chart-no-axes-column",
    ["Teleport"] = "map-pin",
    ["Misc"] = "settings",
    ["Credits"] = "heart",
}

function LegacyWindow:AddTab(title)
    local tabTitle = tostring(title)
    local tab = window:Tab({
        Title = tabTitle,
        Icon = tabIcons[tabTitle] or "layout-grid",
        Color = Color3.fromHex("FF0000"),
    })
    return wrapSection(tab:Section({Title = "General"}), tab)
end

function LegacyWindow:SetMainColor(color)
    window:SetAccent(color)
end

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local CollectionService = game:GetService("CollectionService")
local Lighting = game:GetService("Lighting")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local VIM = VirtualInputManager

local displayName = LocalPlayer.DisplayName

-- ============================================
-- WINDOW
-- ============================================
local window = LegacyWindow

-- ============================================
-- HOME TAB (NEW)
-- ============================================
local Home = window:AddTab("Home")

local joinTime = os.clock()

local function GetExecutorName()
    if identifyexecutor then
        local ok, name = pcall(identifyexecutor)
        if ok and name then return tostring(name) end
    end
    if getexecutorname then
        local ok, name = pcall(getexecutorname)
        if ok and name then return tostring(name) end
    end
    return "Unknown"
end

local executorName = GetExecutorName()

local userLabel = Home:AddLabel("👤 Display Name: " .. LocalPlayer.DisplayName)
userLabel.TextColor3 = Color3.fromRGB(255, 255, 255)

local usernameLabel = Home:AddLabel("🔖 Username: @" .. LocalPlayer.Name)
usernameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)

local executorLabel = Home:AddLabel("⚙️ Executor: " .. executorName)
executorLabel.TextColor3 = Color3.fromRGB(255, 255, 255)

local clockLabel = Home:AddLabel("🕐 Current Time: " .. os.date("%H:%M:%S"))
clockLabel.TextColor3 = Color3.fromRGB(255, 255, 255)

local timePlayedLabel = Home:AddLabel("⏱️ Time in Game: 0d 0h 0m 0s")
timePlayedLabel.TextColor3 = Color3.fromRGB(255, 255, 255)

Home:AddLabel("─────────────────────────")

-- THEME / COLOR SELECTOR
local colorLabel = Home:AddLabel("🎨 UI Color Theme")
colorLabel.TextColor3 = Color3.fromRGB(255, 215, 0)

local colorOptions = {
    {Name = "Green", Color = Color3.fromRGB(0, 255, 100)},
    {Name = "Red", Color = Color3.fromRGB(255, 50, 50)},
    {Name = "Blue", Color = Color3.fromRGB(50, 150, 255)},
    {Name = "Pink", Color = Color3.fromRGB(255, 100, 200)},
    {Name = "Yellow", Color = Color3.fromRGB(255, 215, 0)},
    {Name = "Black", Color = Color3.fromRGB(30, 30, 30)}
}

local colorDropdown = Home:AddDropdown("Select Color", function(selected)
    for _, opt in ipairs(colorOptions) do
        if opt.Name == selected then
            _G.MoonVexThemeColor = opt.Color
            -- Try to update library main color if possible
            pcall(function()
                window:SetMainColor(opt.Color)
            end)
            game:GetService("StarterGui"):SetCore("SendNotification", {
                Title = "MoonVex Hub",
                Text = "Theme changed to " .. opt.Name,
                Duration = 3
            })
            break
        end
    end
end)

for _, opt in ipairs(colorOptions) do
    colorDropdown:Add(opt.Name)
end

-- Live Clock + Time Played updater
task.spawn(function()
    while true do
        clockLabel.Text = "🕐 Current Time: " .. os.date("%H:%M:%S")
        local elapsed = os.clock() - joinTime
        local days = math.floor(elapsed / 86400)
        local hours = math.floor((elapsed % 86400) / 3600)
        local mins = math.floor((elapsed % 3600) / 60)
        local secs = math.floor(elapsed % 60)
        timePlayedLabel.Text = string.format("⏱️ Time in Game: %dd %dh %dm %ds", days, hours, mins, secs)
        task.wait(1)
    end
end)

-- ============================================
-- FARM TAB
-- ============================================
local AutoFarm = window:AddTab("Farm")
AutoFarm:AddLabel("Tools Farm")

local repsPerTick = 1
AutoFarm:AddTextBox("🚀 Thread Speed", function(value)
    local num = tonumber(value)
    if num and num > 0 then repsPerTick = math.floor(num) else repsPerTick = 1 end
end, {placeholder = "Enter Amount (Default: 1)"})

_G.repToggle = false
AutoFarm:AddSwitch("💪 Auto Farm (Equip Any tool)", function(state)
    _G.repToggle = state
    task.spawn(function()
        while _G.repToggle do
            local event = LocalPlayer:FindFirstChild("muscleEvent")
            if event then
                for i = 1, repsPerTick do
                    if not _G.repToggle then break end
                    event:FireServer("rep")
                end
            end
            task.wait(0.01)
        end
    end)
end)

local function manageTool(toolName)
    task.spawn(function()
        while _G[toolName .. "On"] do
            local character = LocalPlayer.Character
            if character then
                local tool = LocalPlayer.Backpack:FindFirstChild(toolName) or character:FindFirstChild(toolName)
                if tool then
                    if tool.Parent ~= character then tool.Parent = character end
                    local event = LocalPlayer:FindFirstChild("muscleEvent")
                    if event then
                        for i = 1, repsPerTick do
                            if not _G[toolName .. "On"] then break end
                            event:FireServer("rep")
                        end
                    else
                        tool:Activate()
                    end
                end
            end
            task.wait(0.01)
        end
    end)
end

AutoFarm:AddSwitch("🏋️ Weight", function(bool) _G.WeightOn = bool; if bool then manageTool("Weight") end end)
AutoFarm:AddSwitch("💪 Pushups", function(bool) _G.PushupsOn = bool; if bool then manageTool("Pushups") end end)
AutoFarm:AddSwitch("🤸 Handstands", function(bool) _G.HandstandsOn = bool; if bool then manageTool("Handstands") end end)
AutoFarm:AddSwitch("🧘 Situps", function(bool) _G.SitupsOn = bool; if bool then manageTool("Situps") end end)

AutoFarm:AddLabel("----------------------------")
AutoFarm:AddLabel("⚡ OP Tools")

local function manageToolCombo(toolName)
    task.spawn(function()
        while _G[toolName .. "On"] do
            local character = LocalPlayer.Character
            local hum = character and character:FindFirstChildOfClass("Humanoid")
            if character and hum then
                local punch = LocalPlayer.Backpack:FindFirstChild("Punch") or character:FindFirstChild("Punch")
                local tool = LocalPlayer.Backpack:FindFirstChild(toolName) or character:FindFirstChild(toolName)
                if punch then
                    if punch.Parent ~= character then hum:EquipTool(punch) end
                    if punch:FindFirstChild("attackTime") then punch.attackTime.Value = 0 end
                    punch:Activate()
                end
                if tool then
                    if tool.Parent ~= character then hum:EquipTool(tool) end
                    local event = LocalPlayer:FindFirstChild("muscleEvent")
                    if event then event:FireServer("rep") end
                    tool:Activate()
                end
            end
            task.wait(0.01)
        end
    end)
end

AutoFarm:AddSwitch("🏋️ Weight + 🥊 Punch", function(bool) _G.WeightOn = bool; if bool then manageToolCombo("Weight") end end)
AutoFarm:AddSwitch("💪 Pushups + 🥊 Punch", function(bool) _G.PushupsOn = bool; if bool then manageToolCombo("Pushups") end end)
AutoFarm:AddSwitch("🤸 Handstand + 🥊 Punch", function(bool) _G.HandstandOn = bool; if bool then manageToolCombo("Handstand") end end)
AutoFarm:AddSwitch("🧘 Situps + 🥊 Punch", function(bool) _G.SitupsOn = bool; if bool then manageToolCombo("Situps") end end)

AutoFarm:AddLabel("----------------------------")
AutoFarm:AddLabel("💨 Treadmill Farm")

local Player = LocalPlayer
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
        if Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
            Player.Character.HumanoidRootPart.CFrame = targetCFrame
            VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.W, false, game)
        end
    end)
end

local function stopAll()
    if posLockConnection then posLockConnection:Disconnect(); posLockConnection = nil end
    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.W, false, game)
end

for _, loc in ipairs(Locations) do
    AutoFarm:AddSwitch(loc.name, function(bool)
        if bool then
            local hrp = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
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

AutoFarm:AddLabel("----------------------------")
AutoFarm:AddLabel("💢 Brawl")

local autoBrawl = false
local godModeToggleFarm = false
local autoWinBrawl = false
local parts = {}

local function manageParts(state)
    if state and #parts == 0 then
        local partSize = 2048
        local totalDistance = 50000
        local startPosition = Vector3.new(-2, -9.5, -2)
        local numberOfParts = math.ceil(totalDistance / partSize)
        for x = 0, numberOfParts - 1 do
            for z = 0, numberOfParts - 1 do
                local positions = {
                    startPosition + Vector3.new(x * partSize, 0, z * partSize),
                    startPosition + Vector3.new(-x * partSize, 0, z * partSize),
                    startPosition + Vector3.new(-x * partSize, 0, -z * partSize),
                    startPosition + Vector3.new(x * partSize, 0, -z * partSize)
                }
                for _, pos in ipairs(positions) do
                    local p = Instance.new("Part")
                    p.Size = Vector3.new(partSize, 1, partSize)
                    p.Position = pos
                    p.Anchored = true
                    p.Transparency = 1
                    p.CanCollide = true
                    p.Parent = workspace
                    table.insert(parts, p)
                end
            end
        end
    elseif not state then
        for _, p in ipairs(parts) do p.CanCollide = false end
    else
        for _, p in ipairs(parts) do p.CanCollide = true end
    end
end

AutoFarm:AddLabel("----------------------------")
AutoFarm:AddLabel("👊 Auto Brawl")

AutoFarm:AddSwitch("🏆 Auto Join Brawl", function(state)
    autoBrawl = state
    task.spawn(function()
        while autoBrawl do
            ReplicatedStorage.rEvents.brawlEvent:FireServer("joinBrawl")
            task.wait(5)
        end
    end)
end)

AutoFarm:AddSwitch("🛡️ God Mode", function(state)
    godModeToggleFarm = state
    manageParts(state)
    if state then
        task.spawn(function()
            while godModeToggleFarm do
                ReplicatedStorage.rEvents.brawlEvent:FireServer("joinBrawl")
                task.wait(0)
            end
        end)
    end
end)

AutoFarm:AddSwitch("⚔️ Auto Win Brawl", function(state)
    autoWinBrawl = state
    if state then
        task.spawn(function()
            while autoWinBrawl do
                local lp = LocalPlayer
                local char = lp.Character
                if char then
                    local punch = lp.Backpack:FindFirstChild("Punch") or char:FindFirstChild("Punch")
                    if punch then
                        punch.Parent = char
                        if punch:FindFirstChild("attackTime") then punch.attackTime.Value = 0 end
                        punch:Activate()
                    end
                    local rHand = char:FindFirstChild("RightHand")
                    local lHand = char:FindFirstChild("LeftHand")
                    if rHand and lHand then
                        for _, target in ipairs(Players:GetPlayers()) do
                            if target ~= lp and target.Character then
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

AutoFarm:AddLabel("----------------------------")
AutoFarm:AddLabel("🏋️ GYM FARM")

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
                    if root then
                        if (root.Position - cframeValue.Position).Magnitude > 5 then
                            root.CFrame = cframeValue
                            task.wait(0.3)
                            pressEKey()
                        end
                        local event = LocalPlayer:FindFirstChild("muscleEvent")
                        if event then event:FireServer(eventName) end
                    end
                    task.wait(0.05)
                end
            end)
        end
    end)
end

local IndustrialFolder = AutoFarm:AddFolder("⚙️ Industrial Gym")
createGymFarm(IndustrialFolder, "⚙️ Auto Industrial Bar Lift", CFrame.new(-5492.24, 81.82, 4644.04), "rep")
createGymFarm(IndustrialFolder, "🏋️ Auto Industrial Bench", CFrame.new(-5014.39, 111.46, 4462.90), "rep")
createGymFarm(IndustrialFolder, "🦵 Auto Industrial Squat", CFrame.new(-5216.36, 90.17, 5420.08), "rep")
createGymFarm(IndustrialFolder, "💢 Auto Industrial Boulder", CFrame.new(-5452.94, 84.47, 5232.03), "rep")

local JungleFolder = AutoFarm:AddFolder("🌴 Jungle Gym")
createGymFarm(JungleFolder, "🏋️ Auto Jungle Lift", CFrame.new(-8652.85, 45.22, 2088.99), "rep")
createGymFarm(JungleFolder, "💪 Auto Jungle Bench Press", CFrame.new(-8173.23, 83.82, 1907.40), "rep")
createGymFarm(JungleFolder, "🦵 Auto Jungle Squat", CFrame.new(-8377.55, 48.71, 2864.90), "rep")
createGymFarm(JungleFolder, "🗿 Auto Jungle Boulder", CFrame.new(-8614.81, 51.90, 2677.37), "rep")

local MuscleKingFolder = AutoFarm:AddFolder("👑 Muscle King")
createGymFarm(MuscleKingFolder, "🏋️ Auto Muscle King Lift", CFrame.new(-8774.03, 52.15, -5664.10), "rep")
createGymFarm(MuscleKingFolder, "💪 Auto Muscle King Bench Press", CFrame.new(-8589.43, 58.00, -6044.57), "rep")
createGymFarm(MuscleKingFolder, "🦵 Auto Muscle King Squat", CFrame.new(-8759.62, 46.50, -6041.16), "rep")
createGymFarm(MuscleKingFolder, "🗿 Auto Muscle King Boulder", CFrame.new(-8942.97, 60.71, -5692.74), "rep")

local LegendsFolder = AutoFarm:AddFolder("🌟 Legends Gym")
createGymFarm(LegendsFolder, "🏋️ Auto Legends Lift", CFrame.new(4532.02, 1025.80, -4002.15), "rep")
createGymFarm(LegendsFolder, "💪 Auto Legends Bench Press", CFrame.new(4109.20, 1035.67, -3802.88), "rep")
createGymFarm(LegendsFolder, "🦵 Auto Legends Squat", CFrame.new(4438.74, 1021.38, -4058.46), "rep")
createGymFarm(LegendsFolder, "🗿 Auto Legends Boulder", CFrame.new(4188.75, 1019.85, -3905.19), "rep")

local MythicalFolder = AutoFarm:AddFolder("🔮 Mythical Gym")
createGymFarm(MythicalFolder, "🏋️ Auto Mythical Lift", CFrame.new(2486.75, 31.91, 847.89), "rep")
createGymFarm(MythicalFolder, "💪 Auto Mythical Bench Press", CFrame.new(2370.74, 57.09, 1243.37), "rep")
createGymFarm(MythicalFolder, "🗿 Auto Mythical Boulder", CFrame.new(2667.31, 58.88, 1202.46), "rep")

local FrostFolder = AutoFarm:AddFolder("❄️ Frost Gym")
createGymFarm(FrostFolder, "🏋️ Auto Frost Lift", CFrame.new(-2917.62, 42.60, -211.29), "rep")
createGymFarm(FrostFolder, "💪 Auto Frost Bench Press", CFrame.new(-3022.97, 41.31, -197.51), "rep")
createGymFarm(FrostFolder, "🦵 Auto Frost Squat", CFrame.new(-2720.66, 27.85, -590.72), "rep")

-- ============================================
-- REBIRTHS TAB
-- ============================================
local rebirths = window:AddTab("Rebirths")
local targetRebirthValue = 10

rebirths:AddTextBox("🔢 Rebirth Target", function(text)
    local newValue = tonumber(text)
    if newValue and newValue > 0 then
        targetRebirthValue = newValue
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "Updated Goal",
            Text = "New goal: " .. tostring(targetRebirthValue) .. " rebirths",
            Duration = 0
        })
    end
end)

local infiniteSwitch
local targetSwitch = rebirths:AddSwitch("🔄 Auto Rebirth Target", function(bool)
    _G.targetRebirthActive = bool
    if bool then
        if _G.infiniteRebirthActive and infiniteSwitch then
            infiniteSwitch:Set(false)
            _G.infiniteRebirthActive = false
        end
        spawn(function()
            while _G.targetRebirthActive and wait(0.1) do
                local currentRebirths = LocalPlayer.leaderstats.Rebirths.Value
                if currentRebirths >= targetRebirthValue then
                    targetSwitch:Set(false)
                    _G.targetRebirthActive = false
                    game:GetService("StarterGui"):SetCore("SendNotification", {
                        Title = "Goal Reached",
                        Text = "You Have Reached " .. tostring(targetRebirthValue) .. " rebirths",
                        Duration = 5
                    })
                    break
                end
                ReplicatedStorage.rEvents.rebirthRemote:InvokeServer("rebirthRequest")
            end
        end)
    end
end, "automatic rebirth until reaching the goal")

infiniteSwitch = rebirths:AddSwitch("♾️ Auto Rebirth (Infinitely)", function(bool)
    _G.infiniteRebirthActive = bool
    if bool then
        if _G.targetRebirthActive and targetSwitch then
            targetSwitch:Set(false)
            _G.targetRebirthActive = false
        end
        spawn(function()
            while _G.infiniteRebirthActive and wait(0.1) do
                ReplicatedStorage.rEvents.rebirthRemote:InvokeServer("rebirthRequest")
            end
        end)
    end
end, "rebirth infinitely")

local sizeSwitch = rebirths:AddSwitch("Auto Size 1📏", function(bool)
    _G.autoSizeActive = bool
    if bool then
        spawn(function()
            while _G.autoSizeActive and wait() do
                ReplicatedStorage.rEvents.changeSpeedSizeRemote:InvokeServer("changeSize", 1)
            end
        end)
    end
end, "Size 1")

local sizeSwitch2 = rebirths:AddSwitch("Auto Size 2📏", function(bool)
    _G.autoSizeActive2 = bool
    if bool then
        spawn(function()
            while _G.autoSizeActive2 and wait() do
                ReplicatedStorage.rEvents.changeSpeedSizeRemote:InvokeServer("changeSize", 2)
            end
        end)
    end
end, "Size 2")

local teleportSwitch = rebirths:AddSwitch("👑 Auto Teleport to Muscle King", function(bool)
    _G.teleportActive = bool
    if bool then
        spawn(function()
            while _G.teleportActive and wait() do
                if LocalPlayer.Character then
                    LocalPlayer.Character:MoveTo(Vector3.new(-8771, 85, -5830))
                end
            end
        end)
    end
end, "Tp to Mk")

local blockedFrames = {
    "strengthFrame",
    "durabilityFrame",
    "agilityFrame",
    "evilKarmaFrame",
    "goodKarmaFrame",
}

local frameSwitch = rebirths:AddSwitch("👁️‍🗨️ Hide All Frames", function(bool)
    if bool then
        for _, name in ipairs(blockedFrames) do
            local frame = ReplicatedStorage:FindFirstChild(name)
            if frame and frame:IsA("GuiObject") then frame.Visible = false end
        end
        if not _G.frameMonitorConnection then
            _G.frameMonitorConnection = ReplicatedStorage.ChildAdded:Connect(function(child)
                for _, name in ipairs(blockedFrames) do
                    if child.Name == name and child:IsA("GuiObject") then child.Visible = false end
                end
            end)
        end
    else
        for _, name in ipairs(blockedFrames) do
            local frame = ReplicatedStorage:FindFirstChild(name)
            if frame and frame:IsA("GuiObject") then frame.Visible = true end
        end
        if _G.frameMonitorConnection then
            _G.frameMonitorConnection:Disconnect()
            _G.frameMonitorConnection = nil
        end
    end
end)
frameSwitch:Set(false)

local selectedUltimate = nil
local autoBuyActive = false
local ultimateRemote = ReplicatedStorage:WaitForChild("rEvents"):WaitForChild("ultimatesRemote")

local upgradeDropdown = rebirths:AddDropdown("📦 Select Ultimate", function(choice)
    selectedUltimate = choice
end)

local items = {
    "RepSpeed", "PetSlot", "ItemCapacity", "DailySpin",
    "ChestRewards", "QuestRewards", "MuscleMind", "JungleSwift",
    "InfernalHealth", "GalaxyGains", "DemonDamage", "GoldenRebirth"
}

for _, itemName in ipairs(items) do
    upgradeDropdown:Add(itemName)
end

rebirths:AddSwitch("🔄 Auto Buy Selected", function(state)
    autoBuyActive = state
    if autoBuyActive then
        task.spawn(function()
            while autoBuyActive do
                if selectedUltimate then
                    pcall(function()
                        ultimateRemote:InvokeServer("upgradeUltimate", selectedUltimate)
                    end)
                end
                task.wait(0.5)
            end
        end)
    end
end)

-- ============================================
-- KILL TAB
-- ============================================
local Killer = window:AddTab("Kill")

local autoGoodKarma = false
local autoBadKarma = false
local autoKill = false
local killTarget = false
local spying = false
local autoPunchNoAnim = false
local targetPlayerNames = {}
local selectedTarget = nil
local targetDropdownItems = {}
local targetPlayerName = nil

Killer:AddLabel("🐲 Select damage or durability pet")
local dropdown = Killer:AddDropdown("Select Pet", function(text)
    local petsFolder = LocalPlayer.petsFolder
    for _, folder in pairs(petsFolder:GetChildren()) do
        if folder:IsA("Folder") then
            for _, pet in pairs(folder:GetChildren()) do
                ReplicatedStorage.rEvents.equipPetEvent:FireServer("unequipPet", pet)
            end
        end
    end
    task.wait(0.2)
    local petName = text
    local petsToEquip = {}
    for _, pet in pairs(LocalPlayer.petsFolder.Unique:GetChildren()) do
        if pet.Name == petName then table.insert(petsToEquip, pet) end
    end
    local maxPets = 8
    local equippedCount = math.min(#petsToEquip, maxPets)
    for i = 1, equippedCount do
        ReplicatedStorage.rEvents.equipPetEvent:FireServer("equipPet", petsToEquip[i])
        task.wait(0.1)
    end
end)
dropdown:Add("Wild Wizard")
dropdown:Add("Mighty Monster")

Killer:AddSwitch("😇 Auto Good Karma", function(bool)
    autoGoodKarma = bool
    task.spawn(function()
        while autoGoodKarma do
            local playerChar = LocalPlayer.Character
            local rightHand = playerChar and playerChar:FindFirstChild("RightHand")
            local leftHand = playerChar and playerChar:FindFirstChild("LeftHand")
            if playerChar and rightHand and leftHand then
                for _, target in ipairs(Players:GetPlayers()) do
                    if target ~= LocalPlayer then
                        local evilKarma = target:FindFirstChild("evilKarma")
                        local goodKarma = target:FindFirstChild("goodKarma")
                        if evilKarma and goodKarma and evilKarma:IsA("IntValue") and goodKarma:IsA("IntValue") and evilKarma.Value > goodKarma.Value then
                            local rootPart = target.Character and target.Character:FindFirstChild("HumanoidRootPart")
                            if rootPart then
                                firetouchinterest(rightHand, rootPart, 1)
                                firetouchinterest(leftHand, rootPart, 1)
                                firetouchinterest(rightHand, rootPart, 0)
                                firetouchinterest(leftHand, rootPart, 0)
                            end
                        end
                    end
                end
            end
            task.wait(0.01)
        end
    end)
end)

Killer:AddSwitch("😈 Auto Bad Karma", function(bool)
    autoBadKarma = bool
    task.spawn(function()
        while autoBadKarma do
            local playerChar = LocalPlayer.Character
            local rightHand = playerChar and playerChar:FindFirstChild("RightHand")
            local leftHand = playerChar and playerChar:FindFirstChild("LeftHand")
            if playerChar and rightHand and leftHand then
                for _, target in ipairs(Players:GetPlayers()) do
                    if target ~= LocalPlayer then
                        local evilKarma = target:FindFirstChild("evilKarma")
                        local goodKarma = target:FindFirstChild("goodKarma")
                        if evilKarma and goodKarma and evilKarma:IsA("IntValue") and goodKarma:IsA("IntValue") and goodKarma.Value > evilKarma.Value then
                            local rootPart = target.Character and target.Character:FindFirstChild("HumanoidRootPart")
                            if rootPart then
                                firetouchinterest(rightHand, rootPart, 1)
                                firetouchinterest(leftHand, rootPart, 1)
                                firetouchinterest(rightHand, rootPart, 0)
                                firetouchinterest(leftHand, rootPart, 0)
                            end
                        end
                    end
                end
            end
            task.wait(0.01)
        end
    end)
end)

local friendWhitelistActive = false
Killer:AddSwitch("👥 Auto Whitelist Friends", function(state)
    friendWhitelistActive = state
    if state then
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and LocalPlayer:IsFriendsWith(player.UserId) then
                if not table.find(_G.whitelistedPlayers, player.Name) then
                    table.insert(_G.whitelistedPlayers, player.Name)
                end
            end
        end
    end
end)

_G.whitelistedPlayers = _G.whitelistedPlayers or {}
local whitelistDropdownItems = {}
local selectedWhitelist = nil

local whitelistDropdown = Killer:AddDropdown("🪽 Add to Whitelist", function(displayName)
    for _, player in ipairs(Players:GetPlayers()) do
        if player.DisplayName == displayName then
            if not table.find(_G.whitelistedPlayers, player.Name) then
                table.insert(_G.whitelistedPlayers, player.Name)
            end
            selectedWhitelist = player.Name
            break
        end
    end
end)

Killer:AddButton("Remove Selected Whitelist", function()
    if selectedWhitelist then
        for i, v in ipairs(_G.whitelistedPlayers) do
            if v == selectedWhitelist then
                table.remove(_G.whitelistedPlayers, i)
                break
            end
        end
        selectedWhitelist = nil
    end
end)

for _, player in ipairs(Players:GetPlayers()) do
    if player ~= LocalPlayer then
        whitelistDropdown:Add(player.DisplayName)
        whitelistDropdownItems[player.Name] = player.DisplayName
    end
end

Players.PlayerAdded:Connect(function(player)
    if player ~= LocalPlayer then
        whitelistDropdown:Add(player.DisplayName)
        whitelistDropdownItems[player.Name] = player.DisplayName
    end
end)

Players.PlayerRemoving:Connect(function(player)
    if whitelistDropdownItems[player.Name] then
        whitelistDropdownItems[player.Name] = nil
        whitelistDropdown:Clear()
        for _, displayName in pairs(whitelistDropdownItems) do
            whitelistDropdown:Add(displayName)
        end
    end
    for i = #_G.whitelistedPlayers, 1, -1 do
        if _G.whitelistedPlayers[i] == player.Name then
            table.remove(_G.whitelistedPlayers, i)
        end
    end
end)

Killer:AddSwitch("🔪 Auto Kill", function(bool)
    autoKill = bool
    task.spawn(function()
        while autoKill do
            local character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
            local rightHand = character:FindFirstChild("RightHand")
            local leftHand = character:FindFirstChild("LeftHand")
            local punch = LocalPlayer.Backpack:FindFirstChild("Punch")
            if punch and not character:FindFirstChild("Punch") then punch.Parent = character end
            if rightHand and leftHand then
                for _, target in ipairs(Players:GetPlayers()) do
                    if target ~= LocalPlayer and target.Character then
                        local isWhitelisted = false
                        for _, name in ipairs(_G.whitelistedPlayers) do
                            if name:lower() == target.Name:lower() then isWhitelisted = true; break end
                        end
                        if not isWhitelisted then
                            local rootPart = target.Character:FindFirstChild("HumanoidRootPart")
                            local humanoid = target.Character:FindFirstChild("Humanoid")
                            if rootPart and humanoid and humanoid.Health > 0 then
                                pcall(function()
                                    firetouchinterest(rightHand, rootPart, 1)
                                    firetouchinterest(leftHand, rootPart, 1)
                                    firetouchinterest(rightHand, rootPart, 0)
                                    firetouchinterest(leftHand, rootPart, 0)
                                end)
                            end
                        end
                    end
                end
            end
            task.wait(0.05)
        end
    end)
end)

local function waitForCharacter()
    local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    repeat task.wait() until LocalPlayer:FindFirstChild("Backpack")
    return char
end

local function ensurePunch(char)
    local punch = char:FindFirstChild("Punch") or LocalPlayer.Backpack:FindFirstChild("Punch")
    if not punch then
        for _, tool in ipairs(LocalPlayer.Backpack:GetChildren()) do
            if tool.Name == "Punch" then punch = tool; break end
        end
    end
    if punch then punch.Parent = char; return punch end
    return nil
end

local targetDropdown = Killer:AddDropdown("🎯 Select Target", function(displayName)
    for _, player in ipairs(Players:GetPlayers()) do
        if player.DisplayName == displayName then
            if not table.find(targetPlayerNames, player.Name) then table.insert(targetPlayerNames, player.Name) end
            selectedTarget = player.Name
            break
        end
    end
end)

Killer:AddButton("👹 Remove Selected Target", function()
    if selectedTarget then
        for i, v in ipairs(targetPlayerNames) do
            if v == selectedTarget then table.remove(targetPlayerNames, i); break end
        end
        selectedTarget = nil
    end
end)

for _, player in ipairs(Players:GetPlayers()) do
    if player ~= LocalPlayer then
        targetDropdown:Add(player.DisplayName)
        targetDropdownItems[player.Name] = player.DisplayName
    end
end

Players.PlayerAdded:Connect(function(player)
    if player ~= LocalPlayer then
        targetDropdown:Add(player.DisplayName)
        targetDropdownItems[player.Name] = player.DisplayName
    end
end)

Players.PlayerRemoving:Connect(function(player)
    if targetDropdownItems[player.Name] then
        targetDropdownItems[player.Name] = nil
        targetDropdown:Clear()
        for _, displayName in pairs(targetDropdownItems) do targetDropdown:Add(displayName) end
    end
    for i = #targetPlayerNames, 1, -1 do
        if targetPlayerNames[i] == player.Name then table.remove(targetPlayerNames, i) end
    end
end)

Killer:AddSwitch("🎯 Start Kill Target", function(state)
    killTarget = state
    if state then
        task.spawn(function()
            while killTarget do
                local char = LocalPlayer.Character or waitForCharacter()
                local punch = ensurePunch(char)
                local rightHand = char:FindFirstChild("RightHand")
                local leftHand = char:FindFirstChild("LeftHand")
                if rightHand and leftHand then
                    if punch then
                        pcall(function()
                            LocalPlayer.muscleEvent:FireServer("punch", "rightHand")
                            LocalPlayer.muscleEvent:FireServer("punch", "leftHand")
                        end)
                    end
                    for _, name in ipairs(targetPlayerNames) do
                        local target = Players:FindFirstChild(name)
                        if target and target ~= LocalPlayer and target.Character then
                            local root = target.Character:FindFirstChild("HumanoidRootPart")
                            local hum = target.Character:FindFirstChild("Humanoid")
                            if root and hum and hum.Health > 0 then
                                pcall(function()
                                    firetouchinterest(rightHand, root, 1)
                                    firetouchinterest(leftHand, root, 1)
                                    firetouchinterest(rightHand, root, 0)
                                    firetouchinterest(leftHand, root, 0)
                                end)
                            end
                        end
                    end
                    task.wait(0.04)
                else
                    task.wait(0.1)
                end
            end
        end)
    end
end)

local spyTargetDropdownItems = {}
local spyTargetDropdown = Killer:AddDropdown("Select View Target", function(displayName)
    for _, player in ipairs(Players:GetPlayers()) do
        if player.DisplayName == displayName then targetPlayerName = player.Name; break end
    end
end)

for _, player in ipairs(Players:GetPlayers()) do
    if player ~= LocalPlayer then
        spyTargetDropdown:Add(player.DisplayName)
        spyTargetDropdownItems[player.Name] = player.DisplayName
    end
end

Players.PlayerAdded:Connect(function(player)
    if player ~= LocalPlayer then
        spyTargetDropdown:Add(player.DisplayName)
        spyTargetDropdownItems[player.Name] = player.DisplayName
    end
end)

Players.PlayerRemoving:Connect(function(player)
    if player ~= LocalPlayer then
        spyTargetDropdownItems[player.Name] = nil
        spyTargetDropdown:Clear()
        for _, displayName in pairs(spyTargetDropdownItems) do spyTargetDropdown:Add(displayName) end
    end
end)

Killer:AddSwitch("🙋‍♂️ View Player", function(bool)
    spying = bool
    if not spying then
        local cam = workspace.CurrentCamera
        cam.CameraSubject = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") or LocalPlayer
        return
    end
    task.spawn(function()
        while spying do
            local target = Players:FindFirstChild(targetPlayerName)
            if target and target ~= LocalPlayer then
                local humanoid = target.Character and target.Character:FindFirstChild("Humanoid")
                if humanoid then workspace.CurrentCamera.CameraSubject = humanoid end
            end
            task.wait(0.1)
        end
    end)
end)

Killer:AddButton("🚫 Remove Punch Anim", function()
    local blockedAnimations = {
        ["rbxassetid://3638729053"] = true,
        ["rbxassetid://3638767427"] = true,
    }
    local function setupAnimationBlocking()
        local char = LocalPlayer.Character
        if not char or not char:FindFirstChild("Humanoid") then return end
        local humanoid = char:FindFirstChild("Humanoid")
        for _, track in pairs(humanoid:GetPlayingAnimationTracks()) do
            if track.Animation then
                local animId = track.Animation.AnimationId
                local animName = track.Name:lower()
                if blockedAnimations[animId] or animName:match("punch") or animName:match("attack") or animName:match("right") then
                    track:Stop()
                end
            end
        end
        if not _G.AnimBlockConnection then
            _G.AnimBlockConnection = humanoid.AnimationPlayed:Connect(function(track)
                if track.Animation then
                    local animId = track.Animation.AnimationId
                    local animName = track.Name:lower()
                    if blockedAnimations[animId] or animName:match("punch") or animName:match("attack") or animName:match("right") then
                        track:Stop()
                    end
                end
            end)
        end
    end
    setupAnimationBlocking()
end)

function RecoveryPunch()
    if _G.AnimBlockConnection then _G.AnimBlockConnection:Disconnect(); _G.AnimBlockConnection = nil end
end

Killer:AddButton("👾 Recover Punch Anim", function() RecoveryPunch() end)

Killer:AddSwitch("👊 Auto Punch [without animation]", function(state)
    autoPunchNoAnim = state
    if state then
        task.spawn(function()
            while autoPunchNoAnim do
                local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
                repeat task.wait() until LocalPlayer:FindFirstChild("Backpack")
                local punch = char:FindFirstChild("Punch") or LocalPlayer.Backpack:FindFirstChild("Punch")
                if not punch then
                    for _, tool in ipairs(LocalPlayer.Backpack:GetChildren()) do
                        if tool.Name == "Punch" then tool.Parent = char end
                    end
                    task.wait(0.05)
                else
                    if punch.Parent ~= char then punch.Parent = char end
                    pcall(function()
                        LocalPlayer.muscleEvent:FireServer("punch", "rightHand")
                        LocalPlayer.muscleEvent:FireServer("punch", "leftHand")
                    end)
                    task.wait(0.03)
                end
            end
        end)
    end
end)

Killer:AddSwitch("🥊 Auto Punch", function(state)
    _G.fastHitActive = state
    if state then
        task.spawn(function()
            while _G.fastHitActive do
                local punch = LocalPlayer.Backpack:FindFirstChild("Punch")
                if punch then
                    punch.Parent = LocalPlayer.Character
                    if punch:FindFirstChild("attackTime") then punch.attackTime.Value = 0 end
                end
                task.wait(0.1)
            end
        end)
        task.spawn(function()
            while _G.fastHitActive do
                local punch = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Punch")
                if punch then punch:Activate() end
                task.wait(0.1)
            end
        end)
    else
        local punch = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Punch")
        if punch then punch.Parent = LocalPlayer.Backpack end
    end
end)

Killer:AddSwitch("God mode", function(State)
    _G.killerGodMode = State
    if State then
        task.spawn(function()
            while _G.killerGodMode do
                ReplicatedStorage.rEvents.brawlEvent:FireServer("joinBrawl")
                task.wait()
            end
        end)
    end
end)

Killer:AddButton("📏 Size 30", function()
    ReplicatedStorage.rEvents.changeSpeedSizeRemote:InvokeServer("changeSize", 30)
end)

Killer:AddButton("📏 Size 2", function()
    ReplicatedStorage.rEvents.changeSpeedSizeRemote:InvokeServer("changeSize", 2)
end)

Killer:AddSwitch("🦵 auto slams", function(state)
    _G.godDamageActive = state
    if state then
        task.spawn(function()
            while _G.godDamageActive do
                local groundSlam = LocalPlayer.Backpack:FindFirstChild("Ground Slam") or (LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Ground Slam"))
                if groundSlam then
                    if groundSlam.Parent == LocalPlayer.Backpack then groundSlam.Parent = LocalPlayer.Character end
                    if groundSlam:FindFirstChild("attackTime") then groundSlam.attackTime.Value = 0 end
                    LocalPlayer.muscleEvent:FireServer("slam")
                    groundSlam:Activate()
                end
                task.wait(0.1)
            end
        end)
    end
end)

Killer:AddLabel("Dead Ring:").TextSize = 22
local ringPart = nil
_G.showDeathRing = false
_G.deathRingRange = 20

Killer:AddTextBox("Range 1-150", function(text)
    local r = tonumber(text)
    if r then _G.deathRingRange = math.clamp(r, 1, 150) end
end)

Killer:AddSwitch("Death Ring", function(state)
    _G.deathRingEnabled = state
    if state then
        if not _G.deathRingConnection then
            _G.deathRingConnection = RunService.Heartbeat:Connect(function()
                local c = LocalPlayer.Character
                local rp = c and c:FindFirstChild("HumanoidRootPart")
                if not rp then return end
                for _, plr in ipairs(Players:GetPlayers()) do
                    if plr ~= LocalPlayer and plr.Character then
                        local targetRoot = plr.Character:FindFirstChild("HumanoidRootPart")
                        if targetRoot then
                            local dist = (rp.Position - targetRoot.Position).Magnitude
                            if dist <= (_G.deathRingRange or 20) then
                                local right = c:FindFirstChild("RightHand")
                                local left = c:FindFirstChild("LeftHand")
                                if right and left then
                                    pcall(function()
                                        firetouchinterest(right, targetRoot, 1)
                                        firetouchinterest(left, targetRoot, 1)
                                        firetouchinterest(right, targetRoot, 0)
                                        firetouchinterest(left, targetRoot, 0)
                                    end)
                                end
                            end
                        end
                    end
                end
            end)
        end
    else
        if _G.deathRingConnection then _G.deathRingConnection:Disconnect(); _G.deathRingConnection = nil end
    end
end)

-- ============================================
-- ROCK TAB
-- ============================================
local Rock = window:AddTab("Rock")

function gettool()
    for i, v in pairs(game.Players.LocalPlayer.Backpack:GetChildren()) do
        if v.Name == "Punch" and game.Players.LocalPlayer.Character:FindFirstChild("Humanoid") then
            game.Players.LocalPlayer.Character.Humanoid:EquipTool(v)
        end
    end

    game:GetService("Players").LocalPlayer.muscleEvent:FireServer("punch", "leftHand")
    game:GetService("Players").LocalPlayer.muscleEvent:FireServer("punch", "rightHand")
    game:GetService("Players").LocalPlayer.muscleEvent:FireServer("punch", "leftHand")
    game:GetService("Players").LocalPlayer.muscleEvent:FireServer("punch", "rightHand")
end

Rock:AddSwitch("💎 Tiny Rock 0", function(Value)
    selectrock = "Tiny Island Rock"
    getgenv().autoFarm = Value
    task.spawn(function()
        while getgenv().autoFarm do
            task.wait(0.01)
            if not getgenv().autoFarm then break end
            if game:GetService("Players").LocalPlayer.Durability.Value >= 0 then
                for i, v in pairs(game:GetService("Workspace").machinesFolder:GetDescendants()) do
                    if v.Name == "neededDurability" and v.Value == 0 and game.Players.LocalPlayer.Character:FindFirstChild("LeftHand") and game.Players.LocalPlayer.Character:FindFirstChild("RightHand") then
                        for _ = 1, 3 do
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.RightHand, 0)
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.RightHand, 1)
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.LeftHand, 0)
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.LeftHand, 1)
                        end
                        gettool()
                    end
                end
            end
        end
    end)
end)

Rock:AddSwitch("🔥 Starter Rock 100", function(Value)
    selectrock = "Starter Island Rock"
    getgenv().autoFarm = Value
    task.spawn(function()
        while getgenv().autoFarm do
            task.wait(0.01)
            if not getgenv().autoFarm then break end
            if game:GetService("Players").LocalPlayer.Durability.Value >= 100 then
                for i, v in pairs(game:GetService("Workspace").machinesFolder:GetDescendants()) do
                    if v.Name == "neededDurability" and v.Value == 100 and game.Players.LocalPlayer.Character:FindFirstChild("LeftHand") and game.Players.LocalPlayer.Character:FindFirstChild("RightHand") then
                        for _ = 1, 3 do
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.RightHand, 0)
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.RightHand, 1)
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.LeftHand, 0)
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.LeftHand, 1)
                        end
                        gettool()
                    end
                end
            end
        end
    end)
end)

Rock:AddSwitch("🏝️ Legend Beach Rock 5K", function(Value)
    selectrock = "Legend Beach Rock"
    getgenv().autoFarm = Value
    task.spawn(function()
        while getgenv().autoFarm do
            task.wait(0.01)
            if not getgenv().autoFarm then break end
            if game:GetService("Players").LocalPlayer.Durability.Value >= 5000 then
                for i, v in pairs(game:GetService("Workspace").machinesFolder:GetDescendants()) do
                    if v.Name == "neededDurability" and v.Value == 5000 and game.Players.LocalPlayer.Character:FindFirstChild("LeftHand") and game.Players.LocalPlayer.Character:FindFirstChild("RightHand") then
                        for _ = 1, 3 do
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.RightHand, 0)
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.RightHand, 1)
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.LeftHand, 0)
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.LeftHand, 1)
                        end
                        gettool()
                    end
                end
            end
        end
    end)
end)

Rock:AddSwitch("❄️ Frozen Rock 150K", function(Value)
    selectrock = "Frost Gym Rock"
    getgenv().autoFarm = Value
    task.spawn(function()
        while getgenv().autoFarm do
            task.wait(0.01)
            if not getgenv().autoFarm then break end
            if game:GetService("Players").LocalPlayer.Durability.Value >= 150000 then
                for i, v in pairs(game:GetService("Workspace").machinesFolder:GetDescendants()) do
                    if v.Name == "neededDurability" and v.Value == 150000 and game.Players.LocalPlayer.Character:FindFirstChild("LeftHand") and game.Players.LocalPlayer.Character:FindFirstChild("RightHand") then
                        for _ = 1, 3 do
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.RightHand, 0)
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.RightHand, 1)
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.LeftHand, 0)
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.LeftHand, 1)
                        end
                        gettool()
                    end
                end
            end
        end
    end)
end)

Rock:AddSwitch("✨ Mythical Rock 400K", function(Value)
    selectrock = "Mythical Gym Rock"
    getgenv().autoFarm = Value
    task.spawn(function()
        while getgenv().autoFarm do
            task.wait(0.01)
            if not getgenv().autoFarm then break end
            if game:GetService("Players").LocalPlayer.Durability.Value >= 400000 then
                for i, v in pairs(game:GetService("Workspace").machinesFolder:GetDescendants()) do
                    if v.Name == "neededDurability" and v.Value == 400000 and game.Players.LocalPlayer.Character:FindFirstChild("LeftHand") and game.Players.LocalPlayer.Character:FindFirstChild("RightHand") then
                        for _ = 1, 3 do
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.RightHand, 0)
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.RightHand, 1)
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.LeftHand, 0)
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.LeftHand, 1)
                        end
                        gettool()
                    end
                end
            end
        end
    end)
end)

Rock:AddSwitch("🔥 Eternal Rock 750K", function(Value)
    selectrock = "Eternal Gym Rock"
    getgenv().autoFarm = Value
    task.spawn(function()
        while getgenv().autoFarm do
            task.wait(0.01)
            if not getgenv().autoFarm then break end
            if game:GetService("Players").LocalPlayer.Durability.Value >= 750000 then
                for i, v in pairs(game:GetService("Workspace").machinesFolder:GetDescendants()) do
                    if v.Name == "neededDurability" and v.Value == 750000 and game.Players.LocalPlayer.Character:FindFirstChild("LeftHand") and game.Players.LocalPlayer.Character:FindFirstChild("RightHand") then
                        for _ = 1, 3 do
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.RightHand, 0)
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.RightHand, 1)
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.LeftHand, 0)
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.LeftHand, 1)
                        end
                        gettool()
                    end
                end
            end
        end
    end)
end)

Rock:AddSwitch("🏆 Legend Rock 1M", function(Value)
    selectrock = "Legend Gym Rock"
    getgenv().autoFarm = Value
    task.spawn(function()
        while getgenv().autoFarm do
            task.wait(0.01)
            if not getgenv().autoFarm then break end
            if game:GetService("Players").LocalPlayer.Durability.Value >= 1000000 then
                for i, v in pairs(game:GetService("Workspace").machinesFolder:GetDescendants()) do
                    if v.Name == "neededDurability" and v.Value == 1000000 and game.Players.LocalPlayer.Character:FindFirstChild("LeftHand") and game.Players.LocalPlayer.Character:FindFirstChild("RightHand") then
                        for _ = 1, 3 do
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.RightHand, 0)
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.RightHand, 1)
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.LeftHand, 0)
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.LeftHand, 1)
                        end
                        gettool()
                    end
                end
            end
        end
    end)
end)

Rock:AddSwitch("👑 Muscle King Rock 5M", function(Value)
    selectrock = "Muscle King Gym Rock"
    getgenv().autoFarm = Value
    task.spawn(function()
        while getgenv().autoFarm do
            task.wait(0.01)
            if not getgenv().autoFarm then break end
            if game:GetService("Players").LocalPlayer.Durability.Value >= 5000000 then
                for i, v in pairs(game:GetService("Workspace").machinesFolder:GetDescendants()) do
                    if v.Name == "neededDurability" and v.Value == 5000000 and game.Players.LocalPlayer.Character:FindFirstChild("LeftHand") and game.Players.LocalPlayer.Character:FindFirstChild("RightHand") then
                        for _ = 1, 3 do
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.RightHand, 0)
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.RightHand, 1)
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.LeftHand, 0)
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.LeftHand, 1)
                        end
                        gettool()
                    end
                end
            end
        end
    end)
end)

Rock:AddSwitch("🌴 Jungle Rock 10M", function(Value)
    selectrock = "Ancient Jungle Rock"
    getgenv().autoFarm = Value
    task.spawn(function()
        while getgenv().autoFarm do
            task.wait(0.01)
            if not getgenv().autoFarm then break end
            if game:GetService("Players").LocalPlayer.Durability.Value >= 10000000 then
                for i, v in pairs(game:GetService("Workspace").machinesFolder:GetDescendants()) do
                    if v.Name == "neededDurability" and v.Value == 10000000 and game.Players.LocalPlayer.Character:FindFirstChild("LeftHand") and game.Players.LocalPlayer.Character:FindFirstChild("RightHand") then
                        for _ = 1, 3 do
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.RightHand, 0)
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.RightHand, 1)
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.LeftHand, 0)
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.LeftHand, 1)
                        end
                        gettool()
                    end
                end
            end
        end
    end)
end)

Rock:AddSwitch("⚙️ Industrial Jungle Rock 25M", function(Value)
    selectrock = "Industrial Jungle Rock"
    getgenv().autoFarm = Value
    task.spawn(function()
        while getgenv().autoFarm do
            task.wait(0.01)
            if not getgenv().autoFarm then break end
            if game:GetService("Players").LocalPlayer.Durability.Value >= 25000000 then
                for i, v in pairs(game:GetService("Workspace").machinesFolder:GetDescendants()) do
                    if v.Name == "neededDurability" and v.Value == 25000000 and game.Players.LocalPlayer.Character:FindFirstChild("LeftHand") and game.Players.LocalPlayer.Character:FindFirstChild("RightHand") then
                        for _ = 1, 3 do
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.RightHand, 0)
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.RightHand, 1)
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.LeftHand, 0)
                            firetouchinterest(v.Parent.Rock, game:GetService("Players").LocalPlayer.Character.LeftHand, 1)
                        end
                        gettool()
                    end
                end
            end
        end
    end)
end)

Rock:AddLabel("👊 Auto Rock V2 (Teleport)")

local FaceDirections = {
    North = Vector3.new(0, 0, -1),
    South = Vector3.new(0, 0, 1),
    East = Vector3.new(1, 0, 0),
    West = Vector3.new(-1, 0, 0),
}

local function LockPosition(CFramePosition)
    _G.lockRunning = true
    _G.LockedCFrame = CFramePosition

    if _G.lockConnection then
        _G.lockConnection:Disconnect()
    end

    _G.lockConnection = game:GetService("RunService").Heartbeat:Connect(function()
        local Character = game.Players.LocalPlayer.Character
        if Character and _G.lockRunning then
            local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
            local Humanoid = Character:FindFirstChild("Humanoid")
            if HumanoidRootPart and Humanoid then
                HumanoidRootPart.CFrame = _G.LockedCFrame
                HumanoidRootPart.Velocity = Vector3.zero
                HumanoidRootPart.RotVelocity = Vector3.zero
                Humanoid.PlatformStand = true
            end
        end
    end)
end

local function UnlockPosition()
    _G.lockRunning = false
    if _G.lockConnection then
        _G.lockConnection:Disconnect()
    end

    local Humanoid = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("Humanoid")
    if Humanoid then
        Humanoid.PlatformStand = false
    end
end

game.Players.LocalPlayer.CharacterAdded:Connect(function(Character)
    task.defer(function()
        if _G.lockRunning and _G.LockedCFrame then
            Character:WaitForChild("HumanoidRootPart").CFrame = _G.LockedCFrame
            LockPosition(_G.LockedCFrame)
        end
    end)
end)

local RockConfigurations = {
    {name = "Jungle Rock", key = "Glitch_Jungle", dur = 10000000, pos = Vector3.new(-7706.23, 4.51, 2918.94), face = "East"},
    {name = "Muscle King Rock", key = "Glitch_MuscleKing", dur = 5000000, pos = Vector3.new(-9040.84, 6.9, -6057.31), face = "East"},
    {name = "Legend Rock", key = "Glitch_Legend", dur = 1000000, pos = Vector3.new(4141.13, 989.23, -4029.81), face = "North"},
    {name = "Eternal Rock", key = "Glitch_Eternal", dur = 750000, pos = Vector3.new(-7223.26, 5.07, -1259.91), face = "West"},
    {name = "Mythical Rock", key = "Glitch_Mythical", dur = 400000, pos = Vector3.new(2224.73, 5.03, 1251.95), face = "West"},
    {name = "Frost Rock", key = "Glitch_Frost", dur = 150000, pos = Vector3.new(-2590.58, 5.03, -241.71), face = "East"},
    {name = "Golden Rock", key = "Glitch_Golden", dur = 5000, pos = Vector3.new(342.33, 5.12, -590.91), face = "West"},
    {name = "Starter Island", key = "Glitch_Starter", dur = 100, pos = Vector3.new(182.07, 5.03, -151.99), face = "West"},
    {name = "Tiny Rock", key = "Glitch_Tiny", dur = 0, pos = Vector3.new(18.27, 5.23, 2093.81), face = "South"}
}

local selectedRockV2 = nil
local rockV2StartActive = false

local rockV2Dropdown = Rock:AddDropdown("🗿 Select Rock V2", function(selected)
    selectedRockV2 = selected
    print("Selected rock V2: " .. selected)
end)

for _, RockConfig in ipairs(RockConfigurations) do
    rockV2Dropdown:Add(RockConfig.name)
end

Rock:AddSwitch("👊 Start Rock V2 Farm", function(Value)
    rockV2StartActive = Value

    if Value then
        if selectedRockV2 == nil then
            game:GetService("StarterGui"):SetCore("SendNotification", {
                Title = "Error",
                Text = "Please select a rock first!",
                Duration = 3
            })
            return
        end

        for _, RockConfig in ipairs(RockConfigurations) do
            if RockConfig.name == selectedRockV2 then
                _G[RockConfig.key] = true
                task.spawn(function()
                    while _G[RockConfig.key] and rockV2StartActive do
                        local LocalPlayer = game.Players.LocalPlayer
                        if LocalPlayer:FindFirstChild("Durability") and LocalPlayer.Durability.Value >= RockConfig.dur then
                            local Direction = FaceDirections[RockConfig.face] or Vector3.new(0, 0, -1)
                            local TargetCFrame = CFrame.new(RockConfig.pos, RockConfig.pos + Direction)
                            local Character = LocalPlayer.Character

                            if Character and Character:FindFirstChild("HumanoidRootPart") then
                                Character.HumanoidRootPart.CFrame = TargetCFrame
                                LockPosition(TargetCFrame)
                            end

                            local PunchTool = LocalPlayer.Backpack:FindFirstChild("Punch") or
                                (Character and Character:FindFirstChild("Punch"))

                            if PunchTool and Character and Character:FindFirstChild("Humanoid") then
                                if PunchTool.Parent ~= Character then
                                    Character.Humanoid:EquipTool(PunchTool)
                                end

                                if PunchTool:FindFirstChild("attackTime") then
                                    PunchTool.attackTime.Value = 0.1
                                end

                                LocalPlayer.muscleEvent:FireServer("punch", "leftHand")
                                LocalPlayer.muscleEvent:FireServer("punch", "rightHand")
                                PunchTool:Activate()
                            end
                        end
                        task.wait()
                    end
                    UnlockPosition()
                    _G[RockConfig.key] = false
                end)
            else
                _G[RockConfig.key] = false
            end
        end
    else
        for _, RockConfig in ipairs(RockConfigurations) do
            _G[RockConfig.key] = false
        end
        UnlockPosition()
        print("Rock V2 farm stopped")
    end
end)

-- Muscle Legends-style pet selection helper used by Fast Farming and Boss.
-- It reads available pet attributes/values defensively because pet schemas can vary.
local function getPetScore(pet, preferredKeys)
    local best = 0
    for _, key in ipairs(preferredKeys) do
        local ok, value = pcall(function() return pet:GetAttribute(key) end)
        if ok and type(value) == "number" then best = math.max(best, value) end
        local child = pet:FindFirstChild(key)
        if child and (child:IsA("NumberValue") or child:IsA("IntValue")) then
            best = math.max(best, child.Value)
        end
    end
    if best == 0 then
        for _, child in ipairs(pet:GetChildren()) do
            if child:IsA("NumberValue") or child:IsA("IntValue") then
                best = math.max(best, child.Value)
            end
        end
    end
    return best
end

local function equipTopPets(preferredKeys)
    local petsFolder = LocalPlayer:FindFirstChild("petsFolder")
    local unique = petsFolder and petsFolder:FindFirstChild("Unique")
    if not unique then return false end
    local candidates = {}
    for _, pet in ipairs(unique:GetChildren()) do
        table.insert(candidates, {Pet = pet, Score = getPetScore(pet, preferredKeys)})
    end
    table.sort(candidates, function(a, b) return a.Score > b.Score end)
    if #candidates == 0 then return false end
    local remote = ReplicatedStorage:FindFirstChild("rEvents")
        and ReplicatedStorage.rEvents:FindFirstChild("equipPetEvent")
    if not remote then return false end
    for _, folder in ipairs(petsFolder:GetChildren()) do
        if folder:IsA("Folder") then
            for _, pet in ipairs(folder:GetChildren()) do
                pcall(function() remote:FireServer("unequipPet", pet) end)
            end
        end
    end
    task.wait(0.2)
    for index = 1, math.min(8, #candidates) do
        pcall(function() remote:FireServer("equipPet", candidates[index].Pet) end)
        task.wait(0.05)
    end
    return true
end

-- ============================================
-- BOSS TAB
-- ============================================
local Boss = window:AddTab("Boss")
Boss:AddLabel("👹 Boss Farming:")
Boss.StatusLabel = Boss:AddLabel("Status: Waiting for Boss")
Boss.BossLabel = Boss:AddLabel("Boss: None")
Boss.HealthLabel = Boss:AddLabel("Health: 0 / 0")
Boss.NextBossLabel = Boss:AddLabel("Next Boss: N/A")

Boss.Data = {
    Running = false,
    Generation = 0,
    ContinueTraining = true,
    Phase = "Waiting",
    PunchInterval = 0.3,
    LastPunch = 0,
    AttackSequence = nil,
    EvadeUntil = 0,
    EvadeDistance = 230,
    PunchBehindDistance = 45,
    StompHealthThreshold = 0.35,
    DodgeStomps = false,
    OpenChests = true,
    UseBestPets = true,
    GrowBody = true
}

Boss:AddSwitch("Max Size and Speed", function(enabled)
    Boss.Data.GrowBody = enabled
    if enabled then
        pcall(function()
            ReplicatedStorage.rEvents.changeSpeedSizeRemote:InvokeServer("changeSize", 30)
            ReplicatedStorage.rEvents.changeSpeedSizeRemote:InvokeServer("changeSpeed", 2)
        end)
    end
end)

Boss:AddSwitch("Best Boss Pets", function(enabled)
    Boss.Data.UseBestPets = enabled
    if enabled then
        equipTopPets({"BossDamage", "Boss", "Damage", "Strength", "Multiplier"})
    end
end)

Boss:AddButton("Equip Best Boss Pets", function()
    equipTopPets({"BossDamage", "Boss", "Damage", "Strength", "Multiplier"})
end)

local function formatNumberBoss(num)
    if num >= 1e18 then return string.format("%.2fQi", num/1e18) end
    if num >= 1e15 then return string.format("%.2fQa", num/1e15) end
    if num >= 1e12 then return string.format("%.2fT", num/1e12) end
    if num >= 1e9 then return string.format("%.2fB", num/1e9) end
    if num >= 1e6 then return string.format("%.2fM", num/1e6) end
    if num >= 1e3 then return string.format("%.2fK", num/1e3) end
    return string.format("%.0f", num)
end

local function findActiveBoss()
    local model, stats, health, maxHealth, hitbox
    pcall(function()
        for _, candidate in ipairs(CollectionService:GetTagged("BossEventBoss")) do
            if candidate:IsA("Model") and candidate:IsDescendantOf(workspace) then model = candidate; break end
        end
        if not model then
            local events = workspace:FindFirstChild("Events")
            local bossFolder = events and (events:FindFirstChild("BossEvent") or events:FindFirstChild("BossArena"))
            if bossFolder then
                for _, candidate in ipairs(bossFolder:GetDescendants()) do
                    if candidate:IsA("Model") then
                        local hasHitbox = candidate:FindFirstChild("BossDamageHitbox", true)
                        local hasTag = CollectionService:HasTag(candidate, "BossEventBoss")
                        if hasHitbox or hasTag then model = candidate; break end
                    end
                end
            end
        end
        if not model then return end
        stats = model:FindFirstChild("stats")
        health = stats and stats:FindFirstChild("Health")
        maxHealth = stats and stats:FindFirstChild("MaxHealth")
        hitbox = model:FindFirstChild("BossDamageHitbox", true)
        if not hitbox or not hitbox:IsA("BasePart") then model = nil; return end
    end)
    if not model then return nil end
    return model, health, maxHealth, hitbox
end

local function getBossHeadPosition(model, hitbox)
    local head = model:FindFirstChild("Head", true) or model:FindFirstChild("head", true)
    if head and head:IsA("BasePart") then return head.Position end
    if head and head:IsA("Bone") then return head.WorldPosition end
    return hitbox.Position + Vector3.new(0, hitbox.Size.Y * 0.35, 0)
end

local function evadeAttack(model, hitbox, root, humanoid)
    local sequence = model:GetAttribute("BossAttackSequence")
    local attackKind = model:GetAttribute("BossAttackKind")
    local attackCFrame = model:GetAttribute("BossAttackCFrame")
    local impactTime = model:GetAttribute("BossAttackImpactTime")
    if typeof(sequence) == "number" and sequence ~= Boss.Data.AttackSequence then
        Boss.Data.AttackSequence = sequence
        if typeof(attackKind) == "string" and typeof(attackCFrame) == "CFrame" and typeof(impactTime) == "number" then
            Boss.Data.EvadeUntil = os.clock() + 0.6
        end
    end
    if typeof(attackCFrame) ~= "CFrame" or os.clock() > Boss.Data.EvadeUntil then return end
    attackKind = string.lower(tostring(attackKind or ""))
    if string.find(attackKind, "punch", 1, true) then
        local center = getBossHeadPosition(model, hitbox)
        local direction = Vector3.new(attackCFrame.LookVector.X, 0, attackCFrame.LookVector.Z)
        if direction.Magnitude < 1 then direction = Vector3.new(hitbox.CFrame.LookVector.X, 0, hitbox.CFrame.LookVector.Z) end
        if direction.Magnitude < 1 then direction = Vector3.new(0, 0, 1) end
        local safePosition = center - direction.Unit * Boss.Data.PunchBehindDistance
        root.CFrame = CFrame.lookAt(safePosition, center)
        root.AssemblyLinearVelocity = Vector3.zero
        Boss.StatusLabel.Text = "Status: Dodging Punch"
        return "Punch"
    end
    if not string.find(attackKind, "stomp", 1, true) then return end
    if humanoid.Health / math.max(humanoid.MaxHealth, 1) <= Boss.Data.StompHealthThreshold then
        Boss.Data.DodgeStomps = true
    end
    if not Boss.Data.DodgeStomps then return end
    local direction = Vector3.new(root.Position.X - attackCFrame.Position.X, 0, root.Position.Z - attackCFrame.Position.Z)
    if direction.Magnitude < 1 then direction = Vector3.new(-attackCFrame.LookVector.X, 0, -attackCFrame.LookVector.Z) end
    if direction.Magnitude < 1 then direction = Vector3.new(1, 0, 0) end
    direction = direction.Unit
    local safePosition = attackCFrame.Position + direction * Boss.Data.EvadeDistance + Vector3.new(0, 18, 0)
    root.CFrame = CFrame.lookAt(safePosition, attackCFrame.Position)
    root.AssemblyLinearVelocity = Vector3.zero
    Boss.StatusLabel.Text = "Status: Dodging Stomp"
    return "Stomp"
end

local function attackBoss(model, health, maxHealth, hitbox)
    local character = LocalPlayer.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if not root or not humanoid or humanoid.Health <= 0 then return end
    local evadeMode = evadeAttack(model, hitbox, root, humanoid)
    if evadeMode == "Stomp" then return end
    local punch = character:FindFirstChild("Punch") or LocalPlayer.Backpack:FindFirstChild("Punch")
    if punch and punch.Parent ~= character then pcall(function() humanoid:EquipTool(punch) end) end
    local leftHand = character:FindFirstChild("LeftHand")
    local rightHand = character:FindFirstChild("RightHand")
    local center = getBossHeadPosition(model, hitbox)
    if evadeMode ~= "Punch" then root.CFrame = CFrame.lookAt(center, center + hitbox.CFrame.LookVector) end
    root.AssemblyLinearVelocity = Vector3.zero
    pcall(function()
        if leftHand then firetouchinterest(hitbox, leftHand, 0); firetouchinterest(hitbox, leftHand, 1) end
        if rightHand then firetouchinterest(hitbox, rightHand, 0); firetouchinterest(hitbox, rightHand, 1) end
    end)
    if os.clock() - Boss.Data.LastPunch >= Boss.Data.PunchInterval then
        Boss.Data.LastPunch = os.clock()
        pcall(function()
            LocalPlayer.muscleEvent:FireServer("punch", "leftHand")
            LocalPlayer.muscleEvent:FireServer("punch", "rightHand")
            if punch then punch:Activate() end
        end)
    end
    Boss.BossLabel.Text = "Boss: " .. (workspace:GetAttribute("BossDisplayName") or model.Name)
    Boss.HealthLabel.Text = "Health: " .. formatNumberBoss(health and health.Value or 0) .. " / " .. formatNumberBoss(maxHealth and maxHealth.Value or 0)
end

local function collectChest(generation)
    if not Boss.Data.OpenChests then return end
    Boss.StatusLabel.Text = "Status: Waiting for Chest"
    local startedAt = os.clock()
    local chest, prompt, part
    repeat
        pcall(function()
            for _, candidate in ipairs(CollectionService:GetTagged("BossEventChest")) do
                if candidate:IsDescendantOf(workspace) then chest = candidate; break end
            end
            if not chest then chest = workspace:FindFirstChild("BossChest", true) end
            if chest then
                prompt = chest:FindFirstChild("bossChestPrompt", true)
                part = prompt and prompt.Parent or (chest:IsA("Model") and (chest.PrimaryPart or chest:FindFirstChildWhichIsA("BasePart", true))) or chest
            end
        end)
        if chest and chest:GetAttribute("BossChestEmerging") ~= true then break end
        task.wait(0.1)
    until not Boss.Data.Running or Boss.Data.Generation ~= generation or os.clock() - startedAt >= 12
    if not chest or not part then return end
    Boss.StatusLabel.Text = "Status: Collecting Chest"
    startedAt = os.clock()
    repeat
        local character = LocalPlayer.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")
        if root and chest.Parent and part.Parent then
            pcall(function()
                root.CFrame = CFrame.lookAt(part.Position + Vector3.new(0, 3, 4), part.Position)
                root.AssemblyLinearVelocity = Vector3.zero
            end)
            task.wait(0.15)
            if prompt and prompt.Parent then pcall(function() fireproximityprompt(prompt) end) end
        end
        task.wait(0.25)
    until not Boss.Data.Running or Boss.Data.Generation ~= generation or LocalPlayer:GetAttribute("BossChestPending") == false or not chest.Parent or os.clock() - startedAt >= 12
end

Boss:AddSwitch("Open Chests", function(state)
    Boss.Data.OpenChests = state
end):Set(true)

Boss.ContinueSwitch = Boss:AddSwitch("Continue Farming after Boss Kill", function(state) Boss.Data.ContinueTraining = state end)
Boss.ContinueSwitch:Set(true)

task.spawn(function()
    while true do
        pcall(function()
            local model, health, maxHealth, hitbox = findActiveBoss()
            if model then
                Boss.BossLabel.Text = "Boss: " .. (workspace:GetAttribute("BossDisplayName") or model.Name)
                Boss.HealthLabel.Text = "Health: " .. formatNumberBoss(health and health.Value or 0) .. " / " .. formatNumberBoss(maxHealth and maxHealth.Value or 0)
                Boss.NextBossLabel.Text = "Next Boss: Current boss active"
            else
                Boss.BossLabel.Text = "Boss: None"
                Boss.HealthLabel.Text = "Health: 0 / 0"
                local nextTime = workspace:GetAttribute("BossSpawnNextTime")
                if typeof(nextTime) == "number" then
                    local countdown = math.max(0, math.floor(nextTime - workspace:GetServerTimeNow()))
                    Boss.NextBossLabel.Text = string.format("Next Boss: %dh %dmin %ds", math.floor(countdown/3600), math.floor((countdown%3600)/60), countdown%60)
                else
                    Boss.NextBossLabel.Text = "Next Boss: N/A"
                end
            end
        end)
        task.wait(0.25)
    end
end)

Boss.AutoFarmSwitch = Boss:AddSwitch("Auto Farm Boss", function(state)
    Boss.Data.Running = state
    Boss.Data.Generation = Boss.Data.Generation + 1
    if not state then Boss.StatusLabel.Text = "Status: Disabled"; return end
    local generation = Boss.Data.Generation
    if Boss.Data.UseBestPets then
        task.spawn(function()
            equipTopPets({"BossDamage", "Boss", "Damage", "Strength", "Multiplier"})
        end)
    end
    task.spawn(function()
        local wasFighting = false
        while Boss.Data.Running and Boss.Data.Generation == generation do
            pcall(function()
                local model, health, maxHealth, hitbox = findActiveBoss()
                if model then
                    if not wasFighting then
                        wasFighting = true
                        Boss.Data.AttackSequence = nil
                        Boss.Data.EvadeUntil = 0
                        Boss.Data.DodgeStomps = false
                    end
                    local humanoid = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                    if humanoid and humanoid.Health > 0 then
                        Boss.StatusLabel.Text = "Status: Fighting"
                        attackBoss(model, health, maxHealth, hitbox)
                    else
                        Boss.StatusLabel.Text = "Status: Waiting for Respawn"
                    end
                elseif wasFighting then
                    wasFighting = false
                    pcall(function() collectChest(generation) end)
                    Boss.BossLabel.Text = "Boss: None"
                    Boss.HealthLabel.Text = "Health: 0 / 0"
                    Boss.StatusLabel.Text = "Status: Waiting for Boss"
                else
                    Boss.StatusLabel.Text = "Status: Waiting for Boss"
                end
            end)
            task.wait(wasFighting and 0.03 or 0.25)
        end
    end)
end)

-- ============================================
-- FAST FARM TAB (Muscle Legends feature adaptation)
-- ============================================
-- FAST FARM TAB
-- ============================================
local FastFarming = window:AddTab("Fast Farming (Packs)")

-- Eksik olan formatNumber fonksiyonu eklendi
local function formatNumber(num)
    if num >= 1e18 then return string.format("%.2fQi", num/1e18) end
    if num >= 1e15 then return string.format("%.2fQa", num/1e15) end
    if num >= 1e12 then return string.format("%.2fT", num/1e12) end
    if num >= 1e9 then return string.format("%.2fB", num/1e9) end
    if num >= 1e6 then return string.format("%.2fM", num/1e6) end
    if num >= 1e3 then return string.format("%.2fK", num/1e3) end
    return string.format("%.0f", num)
end

local leaderstats = LocalPlayer:WaitForChild("leaderstats")
local strengthStat = leaderstats:WaitForChild("Strength")
local rebirthsStat = leaderstats:WaitForChild("Rebirths")
local durabilityStat = LocalPlayer:WaitForChild("Durability")

local isRebirthActive = false
local isStrengthActive = false
local repSpeed = 462
local rebirthSpeed = 10
local lastRebirthRequest = 0
local rebirthStartTime = 0
local rebirthTotalTime = 0
local rebirthGained = 0
local lastRebirthCount = rebirthsStat.Value
local rebirthTarget = nil
local strengthStartTime = 0
local strengthTotalTime = 0
local strengthGained = 0
local lastStrength = strengthStat.Value

FastFarming:AddLabel("👑 Rebirths")
FastFarming:AddSwitch("Best Pets", function(enabled)
    if enabled then
        equipTopPets({"Strength", "RepSpeed", "Multiplier", "Power"})
    end
end)
FastFarming:AddButton("Equip Best Pets", function()
    equipTopPets({"Strength", "RepSpeed", "Multiplier", "Power"})
end)
FastFarming:AddTextBox("Stop at Rebirths", function(inputText)
    local cleaned = string.lower(tostring(inputText or ""))
    local value = tonumber(inputText)
    if value and value >= 0 then
        rebirthTarget = math.floor(value)
    elseif cleaned == "" or cleaned == "never" then
        rebirthTarget = nil
    end
end, {placeholder = "Never"})
local rebStatus = FastFarming:AddLabel("Status: Inactive"); rebStatus.TextColor3 = Color3.fromRGB(255, 80, 80)
local rebRuntime = FastFarming:AddLabel("Runtime: 0d 0h 0m 0s")
local rebStats = FastFarming:AddLabel("Rebirths: " .. formatNumber(rebirthsStat.Value) .. " | Gained: 0")
local rebPace = FastFarming:AddLabel("Pace: -- / Min | -- / Hour | -- / Day | -- / Week")
local rebAverage = FastFarming:AddLabel("Average: -- / Min | -- / Hour | -- / Day | -- / Week")

-- FastStrengthToggle'ı önceden tanımla (nil referans hatasını önlemek için)
local FastStrengthToggle

local rebToggle
rebToggle = FastFarming:AddSwitch("⚡ Fast Rebirth", function(state)
    isRebirthActive = state
    if state then
        if isStrengthActive and FastStrengthToggle then FastStrengthToggle:Set(false) end
        rebirthStartTime = os.clock()
        rebStatus.Text = "Status: Rebirthing..."; rebStatus.TextColor3 = Color3.fromRGB(80, 255, 120)
        task.spawn(function()
            while isRebirthActive do
                local currentReb = rebirthsStat.Value
                if rebirthTarget and currentReb >= rebirthTarget then
                    isRebirthActive = false
                    rebStatus.Text = "Status: Target Reached"
                    rebStatus.TextColor3 = Color3.fromRGB(255, 190, 70)
                    if rebToggle then pcall(function() rebToggle:Set(false) end) end
                    break
                end
                local targetStrength = 5000 + currentReb * 2550
                if strengthStat.Value < targetStrength then
                    LocalPlayer.muscleEvent:FireServer("rep")
                    rebStatus.Text = "Status: Training Strength..."
                else
                    if os.clock() - lastRebirthRequest > (1 / rebirthSpeed) then
                        lastRebirthRequest = os.clock()
                        ReplicatedStorage.rEvents.rebirthRemote:InvokeServer("rebirthRequest")
                        rebStatus.Text = "Status: Requesting Rebirth..."
                    end
                end
                task.wait(0.01)
            end
        end)
    else
        rebStatus.Text = "Status: Inactive"; rebStatus.TextColor3 = Color3.fromRGB(255, 80, 80)
    end
end)

rebirthsStat:GetPropertyChangedSignal("Value"):Connect(function()
    local current = rebirthsStat.Value
    if current > lastRebirthCount then
        rebirthGained = rebirthGained + (current - lastRebirthCount)
        rebStats.Text = "Rebirths: " .. formatNumber(current) .. " | Gained: " .. formatNumber(rebirthGained)
        lastRebirthCount = current
    end
end)

FastFarming:AddLabel("=============================================================")

FastFarming:AddLabel("💪 Fast Strength")
local strStatus = FastFarming:AddLabel("Status: Inactive"); strStatus.TextColor3 = Color3.fromRGB(255, 80, 80)
local strRuntime = FastFarming:AddLabel("Runtime: 0d 0h 0m 0s")
local strStats = FastFarming:AddLabel("Strength: " .. formatNumber(strengthStat.Value) .. " | Gained: 0")
local strDura = FastFarming:AddLabel("Durability: " .. formatNumber(durabilityStat.Value) .. " | Gained: 0")
local strPace = FastFarming:AddLabel("Strength: --/S | --/Min | --/Hour | --/Day | --/Week")
local strAvg = FastFarming:AddLabel("Durability: --/S | --/Min | --/Hour | --/Day | --/Week")

FastFarming:AddButton("Reset Calcs (Strength)", function()
    strengthGained = 0; lastStrength = strengthStat.Value
    strengthTotalTime = 0; strengthStartTime = os.clock()
    strStats.Text = "Strength: " .. formatNumber(strengthStat.Value) .. " | Gained: 0"
    strPace.Text = "Strength: --/S | --/Min | --/Hour | --/Day | --/Week"
end)

FastFarming:AddTextBox("Rep Speed", function(inputText)
    local val = tonumber(inputText)
    if val and val > 0 then repSpeed = math.clamp(math.floor(val), 1, 1100) end
end, {placeholder = "Recommended: 295 - 305"})

FastStrengthToggle = FastFarming:AddSwitch("⚡ Fast Strength", function(state)
    isStrengthActive = state
    if state then
        if isRebirthActive then rebToggle:Set(false) end
        strengthStartTime = os.clock()
        strStatus.Text = "Status: Farming"; strStatus.TextColor3 = Color3.fromRGB(80, 255, 120)
        task.spawn(function()
            local tokens = 0
            local lastTick = os.clock()
            while isStrengthActive do
                local now = os.clock()
                local dt = now - lastTick
                lastTick = now
                tokens = math.min(24, tokens + repSpeed * dt)
                while tokens >= 1 do
                    LocalPlayer.muscleEvent:FireServer("rep")
                    tokens = tokens - 1
                end
                task.wait()
            end
        end)
    else
        strStatus.Text = "Status: Inactive"; strStatus.TextColor3 = Color3.fromRGB(255, 80, 80)
    end
end)

strengthStat:GetPropertyChangedSignal("Value"):Connect(function()
    local current = strengthStat.Value
    if current > lastStrength then
        strengthGained = strengthGained + (current - lastStrength)
        strStats.Text = "Strength: " .. formatNumber(current) .. " | Gained: " .. formatNumber(strengthGained)
        lastStrength = current
    end
end)

task.spawn(function()
    while true do
        if isRebirthActive then
            local elapsed = rebirthTotalTime + (os.clock() - rebirthStartTime)
            rebRuntime.Text = string.format("Runtime: %dd %dh %dm %ds", math.floor(elapsed / 86400), math.floor((elapsed % 86400) / 3600), math.floor((elapsed % 3600) / 60), math.floor(elapsed % 60))
            local hours = elapsed / 3600
            if hours > 0 then
                local rateH = rebirthGained / hours
                rebPace.Text = string.format("Pace: %s/Min | %s/Hour | %s/Day | %s/Week", formatNumber(rateH / 60), formatNumber(rateH), formatNumber(rateH * 24), formatNumber(rateH * 168))
                rebAverage.Text = string.format("Average: %s/Min | %s/Hour | %s/Day | %s/Week", formatNumber(rateH / 60), formatNumber(rateH), formatNumber(rateH * 24), formatNumber(rateH * 168))
            end
        end
        if isStrengthActive then
            local elapsed = strengthTotalTime + (os.clock() - strengthStartTime)
            strRuntime.Text = string.format("Runtime: %dd %dh %dm %ds", math.floor(elapsed / 86400), math.floor((elapsed % 86400) / 3600), math.floor((elapsed % 3600) / 60), math.floor(elapsed % 60))
            local seconds = elapsed
            if seconds > 0 then
                local rateS = strengthGained / seconds
                strPace.Text = string.format("Strength: %s/S | %s/Min | %s/Hour | %s/Day | %s/Week", formatNumber(rateS), formatNumber(rateS * 60), formatNumber(rateS * 3600), formatNumber(rateS * 86400), formatNumber(rateS * 604800))
            end
        end
        task.wait(1)
    end
end)


-- ============================================
-- CHRISTMAS TAB
-- ============================================
-- ============================================
-- CHRISTMAS BOSS SECTION
-- ============================================
-- ============================================
-- CHRISTMAS TAB
-- ============================================
local Christmas = Boss:AddFolder("Christmas Bosses")

Christmas:AddLabel("🎅 Christmas Bosses")
Christmas:AddLabel("─────────────────────────")

local christmasBosses = {
    "Cookie Crusher",
    "Frostfang Yeti",
    "Peppermint Commander",
    "Krampus Warlord",
    "North Star Titan"
}

local selectedBoss = nil
local autoKillActive = false
local killConnection = nil
local totalDamage = 0
local lastHealth = nil

-- Labels
local bossLabel = Christmas:AddLabel("Boss: None")
bossLabel.TextColor3 = Color3.fromRGB(255, 200, 100)

local healthLabel = Christmas:AddLabel("Health: 0 / 0")
healthLabel.TextColor3 = Color3.fromRGB(255, 100, 100)

local damageLabel = Christmas:AddLabel("Your Damage: 0")
damageLabel.TextColor3 = Color3.fromRGB(100, 255, 150)

local statusLabel = Christmas:AddLabel("Status: Idle")
statusLabel.TextColor3 = Color3.fromRGB(200, 200, 200)

Christmas:AddLabel("─────────────────────────")

-- Boss Dropdown
local bossDropdown = Christmas:AddDropdown("Select Boss", function(choice)
    selectedBoss = choice
    bossLabel.Text = "Boss: " .. choice
    totalDamage = 0
    lastHealth = nil
    damageLabel.Text = "Your Damage: 0"
    statusLabel.Text = "Status: Boss Selected"
end)

for _, name in ipairs(christmasBosses) do
    bossDropdown:Add(name)
end

-- Format number
local function formatNum(n)
    if not n then return "0" end
    if n >= 1e12 then return string.format("%.2fT", n/1e12)
    elseif n >= 1e9 then return string.format("%.2fB", n/1e9)
    elseif n >= 1e6 then return string.format("%.2fM", n/1e6)
    elseif n >= 1e3 then return string.format("%.2fK", n/1e3)
    else return tostring(math.floor(n)) end
end

-- Find the boss model
local function findBoss(name)
    local result = nil
    pcall(function()
        -- Search by CollectionService tag
        for _, obj in ipairs(CollectionService:GetTagged("BossEventBoss")) do
            if obj:IsA("Model") and obj:IsDescendantOf(workspace) then
                local display = workspace:GetAttribute("BossDisplayName") or obj.Name
                if string.find(string.lower(display), string.lower(name)) or string.find(string.lower(obj.Name), string.lower(name)) then
                    result = obj
                    return
                end
            end
        end
        -- Fallback: search by name
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("Model") and string.find(string.lower(obj.Name), string.lower(name)) then
                result = obj
                return
            end
        end
    end)
    return result
end

-- Get boss head / hitbox
local function getHead(model)
    local head = model:FindFirstChild("Head", true) or model:FindFirstChild("head", true)
    if head and head:IsA("BasePart") then return head end

    local hitbox = model:FindFirstChild("BossDamageHitbox", true) or model:FindFirstChild("Hitbox", true)
    if hitbox and hitbox:IsA("BasePart") then return hitbox end

    if model.PrimaryPart then return model.PrimaryPart end
    return model:FindFirstChildWhichIsA("BasePart", true)
end

-- Get health
local function getHealth(model)
    local hp, maxhp = 0, 0
    pcall(function()
        local stats = model:FindFirstChild("stats") or model:FindFirstChild("Stats")
        if stats then
            local h = stats:FindFirstChild("Health") or stats:FindFirstChild("health")
            local mh = stats:FindFirstChild("MaxHealth") or stats:FindFirstChild("maxHealth")
            if h then hp = h.Value end
            if mh then maxhp = mh.Value end
        end
    end)
    return hp, maxhp
end

-- Auto Kill Switch
Christmas:AddSwitch("Auto Kill Boss", function(state)
    autoKillActive = state

    if killConnection then
        killConnection:Disconnect()
        killConnection = nil
    end

    if not state then
        statusLabel.Text = "Status: Stopped"
        statusLabel.TextColor3 = Color3.fromRGB(255, 80, 80)
        return
    end

    if not selectedBoss then
        statusLabel.Text = "Status: Select a boss first!"
        statusLabel.TextColor3 = Color3.fromRGB(255, 150, 50)
        return
    end

    statusLabel.Text = "Status: Searching..."
    statusLabel.TextColor3 = Color3.fromRGB(100, 200, 255)

    killConnection = RunService.Heartbeat:Connect(function()
        if not autoKillActive then return end

        local char = LocalPlayer.Character
        if not char then return end

        local root = char:FindFirstChild("HumanoidRootPart")
        local humanoid = char:FindFirstChildOfClass("Humanoid")
        if not root or not humanoid or humanoid.Health <= 0 then return end

        local boss = findBoss(selectedBoss)
        if not boss then
            statusLabel.Text = "Status: Boss not found..."
            healthLabel.Text = "Health: 0 / 0"
            return
        end

        local head = getHead(boss)
        if not head then return end

        -- Update health
        local hp, maxhp = getHealth(boss)
        healthLabel.Text = "Health: " .. formatNum(hp) .. " / " .. formatNum(maxhp)

        -- Damage tracking
        if lastHealth and hp < lastHealth then
            totalDamage = totalDamage + (lastHealth - hp)
            damageLabel.Text = "Your Damage: " .. formatNum(totalDamage)
        end
        lastHealth = hp

        if hp <= 0 then
            statusLabel.Text = "Status: Boss Defeated!"
            statusLabel.TextColor3 = Color3.fromRGB(100, 255, 100)
            return
        end

        statusLabel.Text = "Status: Attacking " .. selectedBoss
        statusLabel.TextColor3 = Color3.fromRGB(255, 80, 80)

        -- ================================
        -- TELEPORT TO HEAD + FOLLOW
        -- ================================
        root.CFrame = CFrame.new(head.Position + Vector3.new(0, 3.5, 0), head.Position)
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero

        -- Equip Punch
        local punch = char:FindFirstChild("Punch") or LocalPlayer.Backpack:FindFirstChild("Punch")
        if punch then
            if punch.Parent ~= char then
                pcall(function() humanoid:EquipTool(punch) end)
            end
            if punch:FindFirstChild("attackTime") then
                punch.attackTime.Value = 0
            end
        end

        -- Touch interest
        local left = char:FindFirstChild("LeftHand")
        local right = char:FindFirstChild("RightHand")

        pcall(function()
            if left then
                firetouchinterest(head, left, 0)
                firetouchinterest(head, left, 1)
            end
            if right then
                firetouchinterest(head, right, 0)
                firetouchinterest(head, right, 1)
            end
        end)

        -- Fire punches
        pcall(function()
            LocalPlayer.muscleEvent:FireServer("punch", "leftHand")
            LocalPlayer.muscleEvent:FireServer("punch", "rightHand")
            if punch then punch:Activate() end
        end)
    end)
end)

Christmas:AddButton("Reset Damage", function()
    totalDamage = 0
    lastHealth = nil
    damageLabel.Text = "Your Damage: 0"
end)

Christmas:AddLabel("─────────────────────────")
Christmas:AddLabel("Tip: Select boss → Enable Auto Kill")
Christmas:AddLabel("Merry Christmas!")

-- ============================================
-- PETS TAB
-- ============================================
local pets = window:AddTab("Pets")
pets:AddLabel("💰 Auto Buy")

local selectedPet = "Orange Hedgehog"
local autoHatchPet = false

local petDropdown = pets:AddDropdown("🐢 Select Pet", function(text)
    selectedPet = text:match("^(.-)%s*%(.-%)$") or text
end)

local petList = {
    "Orange Hedgehog (Basic)", "Silver Dog (Basic)", "Red Kitty (Basic)", "Blue Birdie (Basic)", "Blue Bunny (Basic)", "Core Pup (Basic)",
    "Green Butterfly (Rare)", "Yellow Butterfly (Rare)", "Magic Butterfly (Rare)", "Volt Talon (Rare)",
    "Red Dragon (Epic)", "Purple Dragon (Epic)", "Blue Firecaster (Epic)", "Red Firecaster (Epic)", "Green Firecaster (Epic)", "Reactor Bea (Epic)",
    "Golden Viking (Legendary)", "Gold Warrior (Legendary)", "Infernal Dragon (Legendary)", "Dark Golem (Legendary)", "Muscle Sensei (Legendary)", "Plasma Ravager (Legendary)",
    "Orange Pegasus (Unique)", "White Pegasus (Unique)", "Blue Pheonix (Unique)", "Golden Pheonix (Unique)", "White Pheonix (Unique)", "Crimson Falcon (Unique)", "Purple Falcon (Unique)", "Ultra Birdie (Unique)", "Dark Vampy (Unique)", "Frostwave Legends Penguin (Unique)", "Dark Legends Manticore (Unique)", "Darkstar Hunter (Unique)", "Lightning Strike Phantom (Unique)", "Cybernetic Showdown Dragon (Unique)", "Phantom Genesis Dragon (Unique)", "Eternal Strike Leviathan (Unique)", "Ultimate Supernova Pegasus (Unique)", "Titan Reactor (Unique)", "Neon Guardian (Unique)", "Apex Overlord (Unique)"
}

for _, petName in ipairs(petList) do petDropdown:Add(petName) end

pets:AddSwitch("Auto Open Pet", function(bool)
    autoHatchPet = bool
    if bool then
        spawn(function()
            while autoHatchPet and selectedPet ~= "" do
                local petShopRemote = ReplicatedStorage.rEvents:FindFirstChild("cPetShopRemote") or ReplicatedStorage:FindFirstChild("cPetShopRemote")
                local runtimeFolder = ReplicatedStorage:FindFirstChild("shared") and ReplicatedStorage.shared:FindFirstChild("runtime") and ReplicatedStorage.shared.runtime:FindFirstChild("cPetShopFolder")
                local petToOpen = runtimeFolder and runtimeFolder:FindFirstChild(selectedPet)
                if petToOpen and petShopRemote then
                    pcall(function() petShopRemote:InvokeServer(petToOpen) end)
                end
                task.wait(0.1)
            end
        end)
    end
end)

pets:AddLabel("💫 Auto Buy Aura")

local selectedAura = "Blue Aura"
local autoHatchAura = false

local auraDropdown = pets:AddDropdown("💫 Select Aura", function(text)
    selectedAura = text:match("^(.-)%s*%(.-%)$") or text
end)

local auraList = {
    "Blue Aura (Basic)", "Green Aura (Basic)", "Yellow Aura (Basic)", "Purple Aura (Basic)", "Red Aura (Basic)",
    "Electro (Rare)", "Lightning (Rare)", "Dark Electro (Rare)", "Dark Lightning (Rare)",
    "Azure Tundra (Epic)", "Dark Storm (Epic)", "Inferno (Epic)", "Muscle King (Epic)", "Power Lightning (Epic)", "Purple Nova (Epic)",
    "Supernova (Legendary)", "Ultra Inferno (Legendary)", "Enchanted Mirage (Unique)", "Astral Electro (Unique)", "Eternal Megastrike (Unique)", "Grand Supernova (Unique)", "Entropic Blast (Unique)", "Ultra Mirage (Unique)", "Unstable Mirage (Unique)"
}

for _, auraName in ipairs(auraList) do auraDropdown:Add(auraName) end

pets:AddSwitch("Auto Open Aura", function(bool)
    autoHatchAura = bool
    if bool then
        spawn(function()
            while autoHatchAura and selectedAura ~= "" do
                local petShopRemote = ReplicatedStorage.rEvents:FindFirstChild("cPetShopRemote") or ReplicatedStorage:FindFirstChild("cPetShopRemote")
                local runtimeFolder = ReplicatedStorage:FindFirstChild("shared") and ReplicatedStorage.shared:FindFirstChild("runtime") and ReplicatedStorage.shared.runtime:FindFirstChild("cPetShopFolder")
                local auraToOpen = runtimeFolder and runtimeFolder:FindFirstChild(selectedAura)
                if auraToOpen and petShopRemote then
                    pcall(function() petShopRemote:InvokeServer(auraToOpen) end)
                end
                task.wait(0.1)
            end
        end)
    end
end)

pets:AddLabel("----------------------------")
pets:AddLabel("✨ Auto Evolve Pet")

local selectedEvolvePet = ""
local autoEvolvePet = false

local evolvePetDropdown = pets:AddDropdown("🐾 Select Pet to Evolve", function(text)
    selectedEvolvePet = text:match("^(.-)%s*%(.-%)$") or text
end)

local evolveList = {
    "Orange Hedgehog (Basic)", "Silver Dog (Basic)", "Red Kitty (Basic)", "Blue Birdie (Basic)", "Blue Bunny (Basic)", "Core Pup (Basic)", "Blue Aura (Basic)", "Green Aura (Basic)", "Purple Aura (Basic)", "Red Aura (Basic)", "Yellow Aura (Basic)",
    "Dark Vampy (Advanced)", "Dark Golem (Advanced)", "Green Butterfly (Advanced)", "Yellow Butterfly (Advanced)",
    "Crimson Falcon (Rare)", "Purple Dragon (Rare)", "Orange Pegasus (Rare)", "Purple Falcon (Rare)", "Red Dragon (Rare)", "White Pegasus (Rare)", "Frostwave Legends Penguin (Rare)", "Phantom Genesis Dragon (Rare)", "Eternal Strike Leviathan (Rare)", "Volt Talon (Rare)", "Magic Butterfly (Rare)", "Blue Firecaster (Rare)", "Red Firecaster (Rare)", "Green Firecaster (Rare)", "Ultra Inferno (Rare)",
    "Blue Pheonix (Epic)", "Golden Pheonix (Epic)", "White Pheonix (Epic)", "Dark Legends Manticore (Epic)", "Ultimate Supernova Pegasus (Epic)", "Lightning Strike Phantom (Epic)", "Golden Viking (Epic)", "Reactor Bea (Epic)", "Gold Warrior (Epic)", "Azure Tundra (Epic)", "Grand Supernova (Epic)",
    "Infernal Dragon (Unique)", "Ultra Birdie (Unique)", "Aether Spirit Bunny (Unique)", "Cybernetic Showdown Dragon (Unique)", "Darkstar Hunter (Unique)", "Muscle Sensei (Unique)", "Neon Guardian (Unique)", "Apex Overlord (Unique)", "Plasma Ravager (Unique)", "Titan Reactor (Unique)", "Muscle King (Unique)", "Entropic Blast (Unique)", "Eternal Megastrike (Unique)"
}

for _, item in ipairs(evolveList) do evolvePetDropdown:Add(item) end

pets:AddSwitch("🎯 Auto Evolve Selected Pet", function(state)
    autoEvolvePet = state
    if state then
        if selectedEvolvePet == "" then return end
        local petName = selectedEvolvePet:match("^(.-)%s*%(")
        if not petName then petName = selectedEvolvePet end
        task.spawn(function()
            local maxAttempts = 1000
            while autoEvolvePet do
                pcall(function()
                    ReplicatedStorage.rEvents.petEvolveEvent:FireServer("evolvePet", petName)
                end)
                task.wait(0.5)
                if maxAttempts <= 0 then autoEvolvePet = false; break end
                maxAttempts = maxAttempts - 1
            end
        end)
    end
end)

pets:AddButton("⚡ Quick Evolve (1x)", function()
    if selectedEvolvePet == "" then return end
    local petName = selectedEvolvePet:match("^(.-)%s*%(") or selectedEvolvePet
    pcall(function()
        ReplicatedStorage.rEvents.petEvolveEvent:FireServer("evolvePet", petName)
    end)
end)

pets:AddButton("💥 Quick Evolve (10x)", function()
    if selectedEvolvePet == "" then return end
    local petName = selectedEvolvePet:match("^(.-)%s*%(") or selectedEvolvePet
    for i = 1, 10 do
        pcall(function()
            ReplicatedStorage.rEvents.petEvolveEvent:FireServer("evolvePet", petName)
        end)
        task.wait(0.1)
    end
end)

pets:AddLabel("----------------------------")
pets:AddLabel("💎 Trade System")

local running = false
local selectedTarget = nil
local selectedPet = nil

local playerDropdown = pets:AddDropdown("👤 Choose Player", function(name)
    local username = name:match(" | (.+)") or name
    selectedTarget = game:GetService("Players"):FindFirstChild(username)
end)

local function updatePlayerList(p)
    if p ~= LocalPlayer then playerDropdown:Add(p.DisplayName .. " | " .. p.Name) end
end

for _, player in ipairs(Players:GetPlayers()) do updatePlayerList(player) end
Players.PlayerAdded:Connect(updatePlayerList)

local petDropdown = pets:AddDropdown("🐈 Choose Pet", function(text)
    selectedPet = text:match("^(.-)%s*%(.-%)$") or text
end)

for _, name in ipairs(petList) do petDropdown:Add(name) end

pets:AddSwitch("📫 Auto Trade", function(state)
    running = state
    if not state then return end
    task.spawn(function()
        while running do
            if selectedTarget and selectedPet then
                local tradingEvent = ReplicatedStorage.rEvents.tradingEvent
                local pf = LocalPlayer:FindFirstChild("petsFolder")
                if pf then
                    local folders = { pf:FindFirstChild("Basic"), pf:FindFirstChild("Advanced"), pf:FindFirstChild("Rare"), pf:FindFirstChild("Epic"), pf:FindFirstChild("Unique") }
                    tradingEvent:FireServer("sendTradeRequest", selectedTarget)
                    task.wait(1.5)
                    local offered = 0
                    for _, folder in ipairs(folders) do
                        if folder and running and offered < 6 then
                            local petsToOffer = folder:GetChildren()
                            for i = 1, #petsToOffer do
                                local pet = petsToOffer[i]
                                if not running or offered >= 6 then break end
                                if pet.Name == selectedPet then
                                    tradingEvent:FireServer("offerItem", pet)
                                    offered = offered + 1
                                    task.wait(0.1)
                                end
                            end
                        end
                    end
                    if running then tradingEvent:FireServer("acceptTrade") end
                end
            end
            task.wait(1)
        end
    end)
end)

-- ============================================
-- STATS TAB
-- ============================================
local estadisticas = window:AddTab("Stats")

local SelectPlayerName = ""
local PlayerDrop = estadisticas:AddDropdown("Select Player", function(Value)
    SelectPlayerName = Value:match("| (.+)")
    previousValues = {}
end)

local Playerslist = {}
for _, Plr in pairs(Players:GetPlayers()) do
    table.insert(Playerslist, Plr.DisplayName .. " | " .. Plr.Name)
end
for _, AddPlr in ipairs(Playerslist) do PlayerDrop:Add(AddPlr) end

local function FormatNumberWithCommas(number)
    local formatted = tostring(number):reverse():gsub("(%d%d%d)", "%1,"):reverse()
    return formatted:gsub("^,", "")
end

local function FormatAbbreviated(number)
    local abbreviations = {"", "K", "M", "B", "T", "Qa", "Qi"}
    local abbreviationIndex = 1
    while number >= 1000 do number = number / 1000; abbreviationIndex = abbreviationIndex + 1 end
    return string.format("%.2f", number) .. abbreviations[abbreviationIndex]
end

local function FormatDisplay(value)
    return "[ " .. FormatNumberWithCommas(value) .. " | " .. FormatAbbreviated(value) .. " ]"
end

local previousValues = {}
local Update = estadisticas:AddLabel("")
local Update1 = estadisticas:AddLabel("")
local Update2 = estadisticas:AddLabel("")
local Update3 = estadisticas:AddLabel("")
local Update4 = estadisticas:AddLabel("")
local Update5 = estadisticas:AddLabel("")
local Update6 = estadisticas:AddLabel("")
local Update9 = estadisticas:AddLabel("")
local Update10 = estadisticas:AddLabel("")
local Update11 = estadisticas:AddLabel("")
local Update12 = estadisticas:AddLabel("")
local Update13 = estadisticas:AddLabel("")

task.spawn(function()
    while task.wait(0) do
        if SelectPlayerName ~= "" then
            local player = Players:FindFirstChild(SelectPlayerName)
            if player then
                if player:FindFirstChild("Gems") then Update1.Text = "💎 Gems: " .. FormatDisplay(player.Gems.Value) end
                if player:FindFirstChild("Agility") then Update3.Text = "⚡️ Agility: " .. FormatDisplay(player.Agility.Value) end
                if player:FindFirstChild("Durability") then Update4.Text = "👊 Durability: " .. FormatDisplay(player.Durability.Value) end
                if player:FindFirstChild("muscleKingTime") then Update6.Text = "🕣 Muscle King Time: " .. FormatDisplay(player.muscleKingTime.Value) end
                if player:FindFirstChild("customSize") then Update10.Text = "📏 Custom Size: " .. FormatDisplay(player.customSize.Value) end
                if player:FindFirstChild("customSpeed") then Update11.Text = "⚡️ Custom Speed: " .. FormatDisplay(player.customSpeed.Value) end
                if player:FindFirstChild("evilKarma") then Update12.Text = "😈 Evil Karma: " .. FormatDisplay(player.evilKarma.Value) end
                if player:FindFirstChild("goodKarma") then Update13.Text = "😇 Good Karma: " .. FormatDisplay(player.goodKarma.Value) end
                local leaderstats = player:FindFirstChild("leaderstats")
                if leaderstats then
                    if leaderstats:FindFirstChild("Strength") then Update.Text = "💪 Strength: " .. FormatDisplay(leaderstats.Strength.Value) end
                    if leaderstats:FindFirstChild("Rebirths") then Update2.Text = "🪽 Rebirth: " .. FormatDisplay(leaderstats.Rebirths.Value) end
                    if leaderstats:FindFirstChild("Kills") then Update5.Text = "🔪 Kills: " .. FormatDisplay(leaderstats.Kills.Value) end
                end
                Update9.Text = "📍 Current Map: " .. (player:FindFirstChild("currentMap") and tostring(player.currentMap.Value) or "Unknown")
            end
        end
    end
end)

-- ============================================
-- TELEPORT TAB
-- ============================================
local teleport = window:AddTab("Teleport")

local function tp(pos, name)
    local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    char:WaitForChild("HumanoidRootPart").CFrame = CFrame.new(pos)
    game:GetService("StarterGui"):SetCore("SendNotification", {Title = "MoonVex Hub", Text = name .. " teleported", Duration = 2})
end

teleport:AddButton("🏠 Spawn", function() tp(Vector3.new(2, 8, 115), "Spawn") end)
teleport:AddButton("🔮 Secret Area", function() tp(Vector3.new(1947, 2, 6191), "Secret Area") end)
teleport:AddButton("🏝️ Tiny Island", function() tp(Vector3.new(-34, 7, 1903), "Tiny Island") end)
teleport:AddButton("❄️ Frozen Island", function() tp(Vector3.new(-2600, 3, -403), "Frozen Island") end)
teleport:AddButton("⚡ Mythical Island", function() tp(Vector3.new(2255, 7, 1071), "Mythical Island") end)
teleport:AddButton("🔥 Hell Island", function() tp(Vector3.new(-6768, 7, -1287), "Hell Island") end)
teleport:AddButton("🛡️ Legend Island", function() tp(Vector3.new(4604, 991, -3887), "Legend Island") end)
teleport:AddButton("👑 Muscle King", function() tp(Vector3.new(-8646, 17, -5738), "Muscle King") end)
teleport:AddButton("🌴 Jungle Island", function() tp(Vector3.new(-8659, 6, 2384), "Jungle Island") end)
teleport:AddButton("⚙️ Industrial Gym", function() tp(Vector3.new(-5350, 57, 4929), "Industrial Gym") end)
teleport:AddButton("⚔️ Brawl Regular", function() tp(Vector3.new(-1849, 20, -6335), "Brawl Regular") end)
teleport:AddButton("🏜️ Brawl Desert", function() tp(Vector3.new(960, 17, -7398), "Brawl Desert") end)
teleport:AddButton("🌋 Brawl Lava", function() tp(Vector3.new(4471, 119, -8836), "Brawl Lava") end)

-- ============================================
-- MISC TAB
-- ============================================
local Misc = window:AddTab("Misc")

Misc:AddTextBox("⚡️ Set Speed", function(Value)
    local Speed = tonumber(Value)
    if Speed then _G.SetSpeedValue = Speed end
end)

Misc:AddSwitch("⚡️ Set Speed", function(Value)
    _G.SetSpeedEnabled = Value
    local Humanoid = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if Humanoid then
        if Value then Humanoid.WalkSpeed = _G.SetSpeedValue or 16 else Humanoid.WalkSpeed = 16 end
    end
end)

Misc:AddTextBox("📏 Set Size", function(Value)
    local Size = tonumber(Value)
    if Size then _G.SetSizeValue = Size end
end)

Misc:AddSwitch("📏 Set Size", function(Value)
    _G.SetSizeEnabled = Value
    local HumanoidRootPart = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if HumanoidRootPart then
        if Value then
            _G.OriginalSize = HumanoidRootPart.Size
            local Size = _G.SetSizeValue or 2
            HumanoidRootPart.Size = Vector3.new(Size, Size, Size)
        else
            HumanoidRootPart.Size = _G.OriginalSize or Vector3.new(2, 2, 1)
        end
    end
end)

Misc:AddButton("🚀 FPS Booster", function()
    local lighting = game:GetService("Lighting")
    local terrain = workspace:FindFirstChildOfClass('Terrain')
    lighting.Brightness = 0.5
    lighting.OutdoorAmbient = Color3.fromRGB(120, 120, 120)
    lighting.Ambient = Color3.fromRGB(120, 120, 120)
    lighting.ClockTime = 14
    if terrain then
        terrain.WaterWaveSize = 0
        terrain.WaterWaveSpeed = 0
        terrain.WaterReflectance = 0
    end
    for _, v in pairs(game:GetDescendants()) do
        if v:IsA("ParticleEmitter") or v:IsA("Trail") then v.Enabled = false
        elseif v:IsA("BlurEffect") or v:IsA("SunRaysEffect") then v.Enabled = false end
    end
    game:GetService("StarterGui"):SetCore("SendNotification", {Title = "MoonVex Hub", Text = "FPS Boosted!", Duration = 3})
end)

Misc:AddSwitch("🎰 Auto Fortune Wheel", function(Value)
    _G.autoFortuneWheelActive = Value
    if Value then
        task.spawn(function()
            while _G.autoFortuneWheelActive do
                pcall(function()
                    local wheelRemote = ReplicatedStorage.rEvents:FindFirstChild("openFortuneWheelRemote")
                    local wheelChance = ReplicatedStorage:FindFirstChild("shared") and ReplicatedStorage.shared:FindFirstChild("catalogs") and ReplicatedStorage.shared.catalogs:FindFirstChild("fortuneWheelChances") and ReplicatedStorage.shared.catalogs.fortuneWheelChances:FindFirstChild("Fortune Wheel")
                    if wheelRemote and wheelChance then wheelRemote:InvokeServer("openFortuneWheel", wheelChance) end
                end)
                task.wait(0.5)
            end
        end)
    end
end)

Misc:AddButton("🔄 Rejoin Game", function()
    game:GetService("TeleportService"):Teleport(game.PlaceId, LocalPlayer)
end)

_G.WalkOnWater = false
_G.WaterWalkPart = nil

Misc:AddSwitch("🌊 Walk On Water", function(Value)
    _G.WalkOnWater = Value
    if Value then
        task.spawn(function()
            while _G.WalkOnWater do
                local Root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if Root then
                    local RayParams = RaycastParams.new()
                    RayParams.FilterType = Enum.RaycastFilterType.Exclude
                    RayParams.FilterDescendantsInstances = {LocalPlayer.Character}
                    local Result = workspace:Raycast(Root.Position, Vector3.new(0, -15, 0), RayParams)
                    if Result and Result.Instance and Result.Material == Enum.Material.Water then
                        if not _G.WaterWalkPart then
                            local Part = Instance.new("Part")
                            Part.Name = "MoonVexWaterWalk"
                            Part.Size = Vector3.new(8, 1, 8)
                            Part.Transparency = 1
                            Part.Anchored = true
                            Part.CanCollide = true
                            Part.Parent = workspace
                            _G.WaterWalkPart = Part
                        end
                        _G.WaterWalkPart.CFrame = CFrame.new(Result.Position.X, Result.Position.Y, Result.Position.Z)
                    end
                end
                task.wait()
            end
        end)
    else
        if _G.WaterWalkPart then _G.WaterWalkPart:Destroy(); _G.WaterWalkPart = nil end
    end
end)

_G.LockPosition = false
_G.LockPositionConnection = nil

Misc:AddSwitch("🔒 Lock Position", function(Value)
    _G.LockPosition = Value
    if _G.LockPositionConnection then _G.LockPositionConnection:Disconnect(); _G.LockPositionConnection = nil end
    if Value then
        local Root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if Root then
            local LockedCFrame = Root.CFrame
            _G.LockPositionConnection = RunService.Heartbeat:Connect(function()
                if _G.LockPosition and Root and Root.Parent then
                    Root.CFrame = LockedCFrame
                    Root.AssemblyLinearVelocity = Vector3.zero
                    Root.AssemblyAngularVelocity = Vector3.zero
                end
            end)
        end
    end
end)

Misc:AddButton("🔒 Disable Trade", function()
    _G.TradeEnabled = false
    game:GetService("StarterGui"):SetCore("SendNotification", {Title = "MoonVex Hub", Text = "Trade Disabled", Duration = 2})
end)

Misc:AddButton("🔓 Enable Trade", function()
    _G.TradeEnabled = true
    game:GetService("StarterGui"):SetCore("SendNotification", {Title = "MoonVex Hub", Text = "Trade Enabled", Duration = 2})
end)

_G.NoClip = false
_G.NoClipConnection = nil

Misc:AddSwitch("👻 No Clip", function(Value)
    _G.NoClip = Value
    if _G.NoClipConnection then _G.NoClipConnection:Disconnect(); _G.NoClipConnection = nil end
    if Value then
        _G.NoClipConnection = RunService.Stepped:Connect(function()
            local Character = LocalPlayer.Character
            if Character then
                for _, Part in ipairs(Character:GetDescendants()) do
                    if Part:IsA("BasePart") then Part.CanCollide = false end
                end
            end
        end)
    else
        local Character = LocalPlayer.Character
        if Character then
            for _, Part in ipairs(Character:GetDescendants()) do
                if Part:IsA("BasePart") then Part.CanCollide = true end
            end
        end
    end
end)

_G.InfiniteJumpEnabled = false

Misc:AddSwitch("🦘 Infinite Jump", function(Value)
    _G.InfiniteJumpEnabled = Value
end)

UserInputService.JumpRequest:Connect(function()
    if _G.InfiniteJumpEnabled then
        local Humanoid = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if Humanoid then Humanoid:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

-- ============================================
-- CREDITS TAB (UPDATED)
-- ============================================
local credits = window:AddTab("Credits")

local titleLabel = credits:AddLabel("🔷 MOONVEX HUB V4 🔷")
titleLabel.TextColor3 = Color3.fromRGB(50, 150, 255)
pcall(function()
    titleLabel.TextSize = 22
    titleLabel.Font = Enum.Font.GothamBold
end)

local devLabel = credits:AddLabel("DEVELOPER = WozzyLaco")
pcall(function()
    devLabel.TextSize = 18
    devLabel.Font = Enum.Font.GothamBold
end)

-- Rainbow effect for DEVELOPER
task.spawn(function()
    while true do
        for i = 0, 1, 0.01 do
            devLabel.TextColor3 = Color3.fromHSV(i, 1, 1)
            task.wait(0.05)
        end
    end
end)

credits:AddLabel("─────────────────────────")

local discordNote = credits:AddLabel("Join my Discord server for requests, game features, or any issues!")
discordNote.TextColor3 = Color3.fromRGB(200, 200, 255)

local discordButton = credits:AddButton("📋 Copy Discord Server Link", function()
    setclipboard("https://discord.gg/q6RewTNm6")
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "MoonVex Hub",
        Text = "Discord link copied to clipboard!",
        Duration = 3
    })
end)

credits:AddLabel("─────────────────────────")

local helpersLabel = credits:AddLabel("❤️ Special Thanks to those who helped me:")
helpersLabel.TextColor3 = Color3.fromRGB(255, 50, 50)

local helper1 = credits:AddLabel("• RuLing")
helper1.TextColor3 = Color3.fromRGB(255, 0, 0)

local helper2 = credits:AddLabel("• Halis")
helper2.TextColor3 = Color3.fromRGB(255, 0, 0)

local helper3 = credits:AddLabel("• Henne (Fast Farm & Boss Tabs - Thanks!)")
helper3.TextColor3 = Color3.fromRGB(255, 0, 0)

credits:AddLabel("─────────────────────────")

local thanksLabel = credits:AddLabel("Thank you for the support! ❤️")
thanksLabel.TextColor3 = Color3.fromRGB(255, 150, 200)

credits:AddLabel(" ")

local finalTitle = credits:AddLabel("🚀 MOONVEX HUB V5 🚀")
pcall(function()
    finalTitle.TextSize = 25
    finalTitle.Font = Enum.Font.GothamBold
end)

-- Rainbow effect for final title
task.spawn(function()
    while true do
        for i = 0, 1, 0.01 do
            finalTitle.TextColor3 = Color3.fromHSV(i, 1, 1)
            task.wait(0.05)
        end
    end
end)
