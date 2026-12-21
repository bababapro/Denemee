local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- 🔧 Global servisler (Boss/Kill/Rock crash olmasın diye EN BAŞTA)
local CollectionService = game:GetService("CollectionService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local VirtualInputManager = game:GetService("VirtualInputManager")
local UserInputService = game:GetService("UserInputService")
local StatsService = game:GetService("Stats")
local Lighting = game:GetService("Lighting")
local StarterGui = game:GetService("StarterGui")

local pastebinUrl = "https://pastebin.com/raw/pbkBFCQt"

local success, result = pcall(function()
    return game:HttpGet(pastebinUrl)
end)

if not success then
    LocalPlayer:Kick("⛔ Whitelist sunucusuna bağlanılamadı! Lütfen daha sonra tekrar deneyin.")
    return
end

local Whitelist = {}
for username in result:gmatch("[^\r\n]+") do
    username = username:match("^%s*(.-)%s*$")
    if username ~= "" then
        Whitelist[username] = true
    end
end

if not Whitelist[LocalPlayer.Name] then
    LocalPlayer:Kick("⛔ You are not authorized to use this script!")
    return
end

print("✅ Whitelist onaylandı!")

local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/SynioxStudios/UI/refs/heads/main/Kryvex%20UI.txt", true))()

local window = library:AddWindow("Kryvex Paid | By WozzyLaco | Good Day", {
    title_bar = {
        Color3.fromRGB(175, 20, 230),
        Color3.fromRGB(85, 10, 115),
        Color3.fromRGB(25, 0, 30)
    },
    title_bar_transparency = 0.1,
    background = {
        Color3.fromRGB(0, 0, 0),
        Color3.fromRGB(8, 5, 10),
        Color3.fromRGB(18, 10, 20)
    },
    background_transparency = 0.1,
    main_color = Color3.fromRGB(175, 20, 230),
    min_size = Vector2.new(500, 350),
    can_resize = true
})

--==================================================
-- TÜM TABLARI İSTENEN SIRADA OLUŞTUR
-- Fast Rebirth → Fast Strength → Farm → Kill → Rock → Boss → Rebirths → Stats → Teleport → Misc → Credits
--==================================================
local tabRebirth   = window:AddTab("Fast Rebirth")
local tabStrength  = window:AddTab("Fast Strength")
local AutoFarm     = window:AddTab("Farm")
local Killer       = window:AddTab("Kill")
local Rock         = window:AddTab("Rock")
local Boss         = window:AddTab("Boss")
local rebirths     = window:AddTab("Rebirths")
local Stats        = window:AddTab("Stats")
local Teleport     = window:AddTab("Teleport")
local Misc         = window:AddTab("Miscellaneous")
local credits      = window:AddTab("Credits")

tabRebirth:AddLabel("👀 Fast Rebirth").TextSize = 21

local lp = { player = game:GetService("Players").LocalPlayer }

local services = {
    players = game:GetService("Players"),
    replicatedstorage = game:GetService("ReplicatedStorage"),
    runservice = game:GetService("RunService"),
    muscleEvent = lp.player:WaitForChild("muscleEvent")
}

local replicatedStorage = services.replicatedstorage

--// FORMAT
local suffixes = {
    {1e18, "Qi"}, {1e15, "Qa"}, {1e12, "T"},
    {1e9, "B"}, {1e6, "M"}, {1e3, "K"}
}

local function formatNumber(value)
    value = tonumber(value) or 0
    local absValue = math.abs(value)
    for i = 1, #suffixes do
        local divisor, suffix = suffixes[i][1], suffixes[i][2]
        if absValue >= divisor then
            local formatted = value / divisor
            if math.abs(formatted) >= 100 then
                return string.format("%.0f%s", formatted, suffix)
            elseif math.abs(formatted) >= 10 then
                return string.format("%.1f%s", formatted, suffix)
            else
                return string.format("%.2f%s", formatted, suffix)
            end
        end
    end
    if math.floor(value) == value then return tostring(value) end
    return string.format("%.2f", value)
end

local function makePackFarmState(uiTab)
    local state = {}
    function state:AddLabel(...) return uiTab:AddLabel(...) end
    function state:AddSwitch(...) return uiTab:AddSwitch(...) end
    function state:AddTextBox(...) return uiTab:AddTextBox(...) end
    return state
end

local tabs = {
    rebirths = makePackFarmState(tabRebirth),
    strength = makePackFarmState(tabStrength)
}

--==================================================
-- FAST REBIRTH
--==================================================
tabs.rebirths.leaderstats = lp.player:WaitForChild("leaderstats")
tabs.rebirths.rebirths = tabs.rebirths.leaderstats:WaitForChild("Rebirths")
tabs.rebirths.strength = tabs.rebirths.leaderstats:WaitForChild("Strength")

tabs.rebirths.running = false
tabs.rebirths.workerActive = false
tabs.rebirths.startedAt = 0
tabs.rebirths.timerStarted = false
tabs.rebirths.hasStarted = false
tabs.rebirths.totalElapsed = 0
tabs.rebirths.startRebirths = tabs.rebirths.rebirths.Value
tabs.rebirths.gainedBaselineSet = false
tabs.rebirths.lastRebirthAt = tick()
tabs.rebirths.lastRebirthValue = tabs.rebirths.rebirths.Value
tabs.rebirths.paceBaselineReady = false
tabs.rebirths.petFolders = {}
tabs.rebirths.uniquePets = {}
tabs.rebirths.omegas = {}
tabs.rebirths.swifts = {}
tabs.rebirths.hounds = {}
tabs.rebirths.hydras = {}
tabs.rebirths.tribals = {}
tabs.rebirths.equippedCount = 0
tabs.rebirths.currentPercent = 0
tabs.rebirths.maxSlots = 9
tabs.rebirths.strengthTarget = 0
tabs.rebirths.repsPerBurst = 12
tabs.rebirths.rebirthValueBefore = tabs.rebirths.rebirths.Value

tabs.rebirths.Status = tabs.rebirths:AddLabel("Status: Inactive")
tabs.rebirths.Runtime = tabs.rebirths:AddLabel("Runtime: 0d 0h 0m 0s")
tabs.rebirths.RebirthStats = tabs.rebirths:AddLabel("Rebirths: " .. formatNumber(tabs.rebirths.rebirths.Value) .. " | Gained: 0")
tabs.rebirths.Pace = tabs.rebirths:AddLabel("Pace: -- / Hour | -- / Day | -- / Week")
tabs.rebirths.AveragePace = tabs.rebirths:AddLabel("Average: -- / Hour | -- / Day | -- / Week")
tabs.rebirths.Status.TextColor3 = Color3.fromRGB(255, 80, 80)

tabs.rebirths.updateStats = function()
    tabs.rebirths.RebirthStats.Text = "Rebirths: " .. formatNumber(tabs.rebirths.rebirths.Value) .. " | Gained: " .. formatNumber(tabs.rebirths.rebirths.Value - tabs.rebirths.startRebirths)
end

tabs.rebirths.updateRuntime = function()
    local elapsed = tabs.rebirths.totalElapsed
    if tabs.rebirths.running and tabs.rebirths.timerStarted then
        elapsed = elapsed + tick() - tabs.rebirths.startedAt
    end
    tabs.rebirths.Runtime.Text = string.format("Runtime: %dd %dh %dm %ds",
        math.floor(elapsed / 86400), math.floor((elapsed % 86400) / 3600),
        math.floor((elapsed % 3600) / 60), math.floor(elapsed % 60))
end

tabs.rebirths.updatePace = function()
    if not tabs.rebirths.running then return end
    if not tabs.rebirths.paceBaselineReady then
        tabs.rebirths.paceBaselineReady = true
        tabs.rebirths.timerStarted = true
        tabs.rebirths.startedAt = tick()
        tabs.rebirths.lastRebirthAt = tick()
        tabs.rebirths.lastRebirthValue = tabs.rebirths.rebirths.Value
        tabs.rebirths.averageStartedAt = tick()
        tabs.rebirths.averageStartRebirths = tabs.rebirths.rebirths.Value
        return
    end
    if tabs.rebirths.rebirths.Value <= tabs.rebirths.lastRebirthValue then return end
    local gain = tabs.rebirths.rebirths.Value - tabs.rebirths.lastRebirthValue
    local seconds = (tick() - tabs.rebirths.lastRebirthAt) / gain
    local hourly = 3600 / seconds
    tabs.rebirths.Pace.Text = string.format("Pace: %s / Hour | %s / Day | %s / Week", formatNumber(hourly), formatNumber(hourly * 24), formatNumber(hourly * 168))
    local averageElapsed = tick() - tabs.rebirths.averageStartedAt
    if averageElapsed > 0 then
        local avgHourly = (tabs.rebirths.rebirths.Value - tabs.rebirths.averageStartRebirths) / averageElapsed * 3600
        tabs.rebirths.AveragePace.Text = string.format("Average: %s / Hour | %s / Day | %s / Week", formatNumber(avgHourly), formatNumber(avgHourly * 24), formatNumber(avgHourly * 168))
    end
    tabs.rebirths.lastRebirthAt = tick()
    tabs.rebirths.lastRebirthValue = tabs.rebirths.rebirths.Value
end

tabs.rebirths.unequipAllPets = function()
    local equipEvent = services.replicatedstorage.rEvents.equipPetEvent
    local folders = lp.player.petsFolder:GetChildren()
    for i = 1, #folders do
        local folder = folders[i]
        if folder:IsA("Folder") then
            local pets = folder:GetChildren()
            for j = 1, #pets do
                equipEvent:FireServer("unequipPet", pets[j])
            end
        end
    end
end

tabs.rebirths.equipFarmingPets = function()
    tabs.rebirths.unequipAllPets()
    local omegas, swifts, hounds = {}, {}, {}
    local unique = lp.player.petsFolder.Unique:GetChildren()
    for i = 1, #unique do
        local pet = unique[i]
        local n = pet.Name
        if n == "Omega Overlord" then omegas[#omegas+1] = pet
        elseif n == "Swift Samurai" then swifts[#swifts+1] = pet
        elseif n == "Powercore Hound" then hounds[#hounds+1] = pet end
    end
    local equipEvent = services.replicatedstorage.rEvents.equipPetEvent
    local count, pct = 0, 0
    local maxSlots = tabs.rebirths.maxSlots
    for i = #omegas, 1, -1 do
        if count < maxSlots and pct < 100 then
            equipEvent:FireServer("equipPet", omegas[i])
            pct = pct + 20; count = count + 1
        end
    end
    for i = #swifts, 1, -1 do
        if count < maxSlots and pct < 100 then
            equipEvent:FireServer("equipPet", swifts[i])
            pct = pct + 15; count = count + 1
        end
    end
    if pct >= 100 then
        for i = #hounds, 1, -1 do
            if count < maxSlots then
                equipEvent:FireServer("equipPet", hounds[i])
                count = count + 1
            end
        end
    end
end

tabs.rebirths.equipRebirthPets = function()
    tabs.rebirths.unequipAllPets()
    local hydras, tribals = {}, {}
    local unique = lp.player.petsFolder.Unique:GetChildren()
    for i = 1, #unique do
        local pet = unique[i]
        if pet.Name == "Titanium Hydra" then hydras[#hydras+1] = pet
        elseif pet.Name == "Tribal Overlord" then tribals[#tribals+1] = pet end
    end
    local equipEvent = services.replicatedstorage.rEvents.equipPetEvent
    local count = 0
    local maxSlots = tabs.rebirths.maxSlots
    for i = 1, #hydras do
        if count >= maxSlots then break end
        equipEvent:FireServer("equipPet", hydras[i]); count = count + 1
    end
    for i = 1, #tribals do
        if count >= maxSlots then break end
        equipEvent:FireServer("equipPet", tribals[i]); count = count + 1
    end
end

tabs.rebirths.performRebirth = function()
    tabs.rebirths.strengthTarget = 5000 + tabs.rebirths.rebirths.Value * 2550
    local reps = tabs.rebirths.repsPerBurst
    local muscleEvent = services.muscleEvent
    local strengthVal = tabs.rebirths.strength
    while tabs.rebirths.running and strengthVal.Value < tabs.rebirths.strengthTarget do
        for i = 1, reps do
            if not tabs.rebirths.running then break end
            muscleEvent:FireServer("rep")
        end
        task.wait()
    end
    if tabs.rebirths.running and strengthVal.Value >= tabs.rebirths.strengthTarget then
        tabs.rebirths.equipRebirthPets()
        task.wait()
        tabs.rebirths.rebirthValueBefore = tabs.rebirths.rebirths.Value
        local rebirthRemote = services.replicatedstorage.rEvents.rebirthRemote
        repeat
            rebirthRemote:InvokeServer("rebirthRequest")
            task.wait()
        until tabs.rebirths.rebirths.Value > tabs.rebirths.rebirthValueBefore or not tabs.rebirths.running
    end
end

tabs.rebirths.startWorker = function()
    if tabs.rebirths.workerActive then return end
    tabs.rebirths.workerActive = true
    task.spawn(function()
        while tabs.rebirths.running do
            tabs.rebirths.equipFarmingPets()
            tabs.rebirths.performRebirth()
            task.wait()
        end
        tabs.rebirths.workerActive = false
    end)
end

tabs.rebirths.rebirths:GetPropertyChangedSignal("Value"):Connect(function()
    tabs.rebirths.updatePace()
    tabs.rebirths.updateStats()
end)

tabs.rebirths:AddSwitch("👀 Fast Rebirth", function(state)
    tabs.rebirths.running = state
    if state then
        tabs.rebirths.hasStarted = true
        tabs.rebirths.startedAt = 0
        tabs.rebirths.timerStarted = false
        if not tabs.rebirths.gainedBaselineSet then
            tabs.rebirths.startRebirths = tabs.rebirths.rebirths.Value
            tabs.rebirths.gainedBaselineSet = true
        end
        tabs.rebirths.lastRebirthAt = tick()
        tabs.rebirths.lastRebirthValue = tabs.rebirths.rebirths.Value
        tabs.rebirths.paceBaselineReady = false
        tabs.rebirths.Status.Text = "Status: Rebirthing"
        tabs.rebirths.Status.TextColor3 = Color3.fromRGB(80, 255, 120)
        tabs.rebirths.updateStats()
        tabs.rebirths.startWorker()
    else
        if tabs.rebirths.timerStarted and tabs.rebirths.startedAt > 0 then
            tabs.rebirths.totalElapsed = tabs.rebirths.totalElapsed + tick() - tabs.rebirths.startedAt
            tabs.rebirths.startedAt = 0
            tabs.rebirths.timerStarted = false
        end
        tabs.rebirths.Status.Text = tabs.rebirths.hasStarted and "Status: Paused" or "Status: Inactive"
        tabs.rebirths.Status.TextColor3 = tabs.rebirths.hasStarted and Color3.fromRGB(255, 180, 70) or Color3.fromRGB(255, 80, 80)
        tabs.rebirths.updateRuntime()
    end
end):Set(false)

task.spawn(function()
    while true do
        tabs.rebirths.updateRuntime()
        task.wait(2)
    end
end)

--==================================================
-- FAST STRENGTH
--==================================================
tabStrength:AddLabel("————————————————")
tabStrength:AddLabel("💪 Fast Strength").TextSize = 21

tabs.strength.leaderstats = lp.player:WaitForChild("leaderstats")
tabs.strength.strength = tabs.strength.leaderstats:WaitForChild("Strength")
tabs.strength.durability = lp.player:WaitForChild("Durability")

tabs.strength.running = false
tabs.strength.workerActive = false
tabs.strength.startedAt = 0
tabs.strength.totalElapsed = 0
tabs.strength.timerStarted = false
tabs.strength.gainedBaselineSet = false
tabs.strength.startStrength = tabs.strength.strength.Value
tabs.strength.startDurability = tabs.strength.durability.Value
tabs.strength.lastCalculationAt = tick()
tabs.strength.lastCalculatedStrength = tabs.strength.strength.Value
tabs.strength.lastCalculatedDurability = tabs.strength.durability.Value

tabs.strength.repSpeed = 500
tabs.strength.maxSendRate = 5000
tabs.strength.sendRate = tabs.strength.repSpeed
tabs.strength.sendTokens = 0
tabs.strength.maxBurst = 64
tabs.strength.lastLoopAt = os.clock()

tabs.strength.Status = tabs.strength:AddLabel("Status: Inactive")
tabs.strength.Runtime = tabs.strength:AddLabel("Runtime: 0d 0h 0m 0s")
tabs.strength.StrengthStats = tabs.strength:AddLabel("Strength: " .. formatNumber(tabs.strength.strength.Value) .. " | Gained: 0")
tabs.strength.DurabilityStats = tabs.strength:AddLabel("Durability: " .. formatNumber(tabs.strength.durability.Value) .. " | Gained: 0")
tabs.strength.StrengthPace = tabs.strength:AddLabel("Strength Pace: -- / Hour | -- / Day")
tabs.strength.DurabilityPace = tabs.strength:AddLabel("Durability Pace: -- / Hour | -- / Day")
tabs.strength.StrengthAverage = tabs.strength:AddLabel("Strength Average: -- / Hour | -- / Day")
tabs.strength.DurabilityAverage = tabs.strength:AddLabel("Durability Average: -- / Hour | -- / Day")
tabs.strength.Status.TextColor3 = Color3.fromRGB(255, 80, 80)

tabs.strength:AddTextBox("⚡ Rep Speed:", function(value)
    local speed = tonumber(value)
    if speed then
        speed = math.floor(speed)
        speed = math.clamp(speed, 1, tabs.strength.maxSendRate)
        tabs.strength.repSpeed = speed
        if tabs.strength.running then
            tabs.strength.sendRate = speed
            tabs.strength.sendTokens = 0
            tabs.strength.Status.Text = "Status: Farming | " .. formatNumber(speed) .. " reps/s"
            tabs.strength.Status.TextColor3 = Color3.fromRGB(80, 255, 120)
        end
    end
end)

tabs.strength.updateRuntime = function()
    local elapsed = tabs.strength.totalElapsed
    if tabs.strength.running and tabs.strength.timerStarted then
        elapsed = elapsed + tick() - tabs.strength.startedAt
    end
    tabs.strength.Runtime.Text = string.format("Runtime: %dd %dh %dm %ds",
        math.floor(elapsed / 86400), math.floor((elapsed % 86400) / 3600),
        math.floor((elapsed % 3600) / 60), math.floor(elapsed % 60))
end

tabs.strength.updateStats = function()
    tabs.strength.StrengthStats.Text = "Strength: " .. formatNumber(tabs.strength.strength.Value) .. " | Gained: " .. formatNumber(tabs.strength.strength.Value - tabs.strength.startStrength)
    tabs.strength.DurabilityStats.Text = "Durability: " .. formatNumber(tabs.strength.durability.Value) .. " | Gained: " .. formatNumber(tabs.strength.durability.Value - tabs.strength.startDurability)
end

tabs.strength.updatePace = function()
    if not tabs.strength.running then return end
    if not tabs.strength.timerStarted then
        if tabs.strength.strength.Value == tabs.strength.startStrength and tabs.strength.durability.Value == tabs.strength.startDurability then return end
        tabs.strength.timerStarted = true
        tabs.strength.startedAt = tick()
        tabs.strength.lastCalculationAt = tick()
        tabs.strength.lastCalculatedStrength = tabs.strength.strength.Value
        tabs.strength.lastCalculatedDurability = tabs.strength.durability.Value
    end
end

tabs.strength.calculatePace = function()
    if not tabs.strength.running or not tabs.strength.timerStarted then return end
    local now = tick()
    local elapsed = now - tabs.strength.lastCalculationAt
    if elapsed < 10 then return end
    local sDelta = tabs.strength.strength.Value - tabs.strength.lastCalculatedStrength
    local dDelta = tabs.strength.durability.Value - tabs.strength.lastCalculatedDurability
    if sDelta > 0 then
        local h = sDelta / elapsed * 3600
        tabs.strength.StrengthPace.Text = "Strength Pace: " .. formatNumber(h) .. " / Hour | " .. formatNumber(h * 24) .. " / Day"
    end
    if dDelta > 0 then
        local h = dDelta / elapsed * 3600
        tabs.strength.DurabilityPace.Text = "Durability Pace: " .. formatNumber(h) .. " / Hour | " .. formatNumber(h * 24) .. " / Day"
    end
    local avgElapsed = tabs.strength.totalElapsed + now - tabs.strength.startedAt
    if avgElapsed > 0 then
        local avgS = (tabs.strength.strength.Value - tabs.strength.startStrength) / avgElapsed * 3600
        local avgD = (tabs.strength.durability.Value - tabs.strength.startDurability) / avgElapsed * 3600
        tabs.strength.StrengthAverage.Text = "Strength Average: " .. formatNumber(avgS) .. " / Hour | " .. formatNumber(avgS * 24) .. " / Day"
        tabs.strength.DurabilityAverage.Text = "Durability Average: " .. formatNumber(avgD) .. " / Hour | " .. formatNumber(avgD * 24) .. " / Day"
    end
    tabs.strength.lastCalculationAt = now
    tabs.strength.lastCalculatedStrength = tabs.strength.strength.Value
    tabs.strength.lastCalculatedDurability = tabs.strength.durability.Value
end

tabs.strength.workerLoop = function()
    local muscleEvent = services.muscleEvent
    local heartbeat = services.runservice.Heartbeat
    local maxBurst = tabs.strength.maxBurst
    tabs.strength.lastLoopAt = os.clock()

    while tabs.strength.running do
        local now = os.clock()
        local elapsed = now - tabs.strength.lastLoopAt
        if elapsed > 0.01 then elapsed = 0.01 end
        tabs.strength.lastLoopAt = now

        local rate = tabs.strength.repSpeed
        tabs.strength.sendRate = rate

        local tokens = tabs.strength.sendTokens + rate * elapsed
        if tokens > maxBurst then tokens = maxBurst end
        tabs.strength.sendTokens = tokens

        local burstLimit = math.ceil(rate * 0.01)
        if burstLimit < 1 then burstLimit = 1 end
        if burstLimit > maxBurst then burstLimit = maxBurst end

        local sendCount = math.floor(tokens)
        if sendCount > burstLimit then sendCount = burstLimit end
        if sendCount < 0 then sendCount = 0 end

        local i = 0
        while i < sendCount do
            if not tabs.strength.running then break end
            muscleEvent:FireServer("rep")
            i = i + 1
        end

        tabs.strength.sendTokens = tokens - sendCount

        heartbeat:Wait()
    end
    tabs.strength.workerActive = false
end

tabs.strength.startWorker = function()
    if tabs.strength.workerActive then return end
    tabs.strength.workerActive = true
    task.spawn(tabs.strength.workerLoop)
end

tabs.strength.strength:GetPropertyChangedSignal("Value"):Connect(function()
    tabs.strength.updateStats()
    tabs.strength.updatePace()
end)
tabs.strength.durability:GetPropertyChangedSignal("Value"):Connect(function()
    tabs.strength.updateStats()
    tabs.strength.updatePace()
end)

tabs.strength.FastRepToggle = tabs.strength:AddSwitch("⚡️ Fast Rep", function(state)
    tabs.strength.running = state
    if state then
        if not tabs.strength.gainedBaselineSet then
            tabs.strength.startStrength = tabs.strength.strength.Value
            tabs.strength.startDurability = tabs.strength.durability.Value
            tabs.strength.gainedBaselineSet = true
        end
        tabs.strength.timerStarted = false
        tabs.strength.startedAt = 0
        tabs.strength.sendRate = tabs.strength.repSpeed
        tabs.strength.sendTokens = 0
        tabs.strength.lastLoopAt = os.clock()
        tabs.strength.Status.Text = "Status: Farming | " .. formatNumber(tabs.strength.repSpeed) .. " reps/s"
        tabs.strength.Status.TextColor3 = Color3.fromRGB(80, 255, 120)
        tabs.strength.startWorker()
    else
        if tabs.strength.timerStarted and tabs.strength.startedAt > 0 then
            tabs.strength.totalElapsed = tabs.strength.totalElapsed + tick() - tabs.strength.startedAt
            tabs.strength.startedAt = 0
            tabs.strength.timerStarted = false
        end
        tabs.strength.sendTokens = 0
        tabs.strength.Status.Text = tabs.strength.gainedBaselineSet and "Status: Paused" or "Status: Inactive"
        tabs.strength.Status.TextColor3 = tabs.strength.gainedBaselineSet and Color3.fromRGB(255, 180, 70) or Color3.fromRGB(255, 80, 80)
        tabs.strength.updateRuntime()
    end
end)
tabs.strength.FastRepToggle:Set(false)

task.spawn(function()
    while true do
        tabs.strength.updateRuntime()
        tabs.strength.calculatePace()
        task.wait(0.01)
    end
end)

--==================================================
-- FARM TAB
--==================================================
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
        while _G[toolName.."On"] do
            local character = LocalPlayer.Character
            if character then
                local tool = LocalPlayer.Backpack:FindFirstChild(toolName) or character:FindFirstChild(toolName)
                if tool then
                    if tool.Parent ~= character then tool.Parent = character end
                    local event = LocalPlayer:FindFirstChild("muscleEvent")
                    if event then
                        for i = 1, repsPerTick do
                            if not _G[toolName.."On"] then break end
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
        while _G[toolName.."On"] do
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

--==================================================
-- KILL TAB
--==================================================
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

--==================================================
-- ROCK TAB
--==================================================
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

--==================================================
-- BOSS TAB
--==================================================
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
    DodgeStomps = false
}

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

--==================================================
-- REBIRTHS TAB (AYRI)
--==================================================
rebirths:AddLabel("♻️ Auto Rebirth").TextSize = 21

local targetRebirthValue = 10

rebirths:AddTextBox("🔢 Rebirth Target", function(text)
    local newValue = tonumber(text)
    if newValue and newValue > 0 then
        targetRebirthValue = newValue
        StarterGui:SetCore("SendNotification", {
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
                    StarterGui:SetCore("SendNotification", {
                        Title = "Goal Reached",
                        Text = "You Have Reached " .. tostring(targetRebirthValue) .. " renacimientos",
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

local blockedFramesReb = {
    "strengthFrame",
    "durabilityFrame",
    "agilityFrame",
    "evilKarmaFrame",
    "goodKarmaFrame",
}

local frameSwitch = rebirths:AddSwitch("👁️‍🗨️ Hide All Frames", function(bool)
    if bool then
        for _, name in ipairs(blockedFramesReb) do
            local frame = replicatedStorage:FindFirstChild(name)
            if frame and frame:IsA("GuiObject") then frame.Visible = false end
        end
        if not _G.frameMonitorConnection then
            _G.frameMonitorConnection = replicatedStorage.ChildAdded:Connect(function(child)
                for _, name in ipairs(blockedFramesReb) do
                    if child.Name == name and child:IsA("GuiObject") then child.Visible = false end
                end
            end)
        end
    else
        for _, name in ipairs(blockedFramesReb) do
            local frame = replicatedStorage:FindFirstChild(name)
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

local upgradeDropdown = rebirths:AddDropdown("📦 Select Ultımate", function(choice)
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

--==================================================
-- STATS TAB
--==================================================
Stats:AddLabel("📊 Live Stats").TextSize = 21

local statsStrength = Stats:AddLabel("Strength: ...")
local statsDurability = Stats:AddLabel("Durability: ...")
local statsRebirths = Stats:AddLabel("Rebirths: ...")
local statsAgility = Stats:AddLabel("Agility: ...")

task.spawn(function()
    while true do
        pcall(function()
            local ls = LocalPlayer:FindFirstChild("leaderstats")
            if ls then
                if ls:FindFirstChild("Strength") then statsStrength.Text = "Strength: " .. formatNumber(ls.Strength.Value) end
                if ls:FindFirstChild("Rebirths") then statsRebirths.Text = "Rebirths: " .. formatNumber(ls.Rebirths.Value) end
            end
            local dur = LocalPlayer:FindFirstChild("Durability")
            if dur then statsDurability.Text = "Durability: " .. formatNumber(dur.Value) end
            local agi = LocalPlayer:FindFirstChild("Agility")
            if agi then statsAgility.Text = "Agility: " .. formatNumber(agi.Value) end
        end)
        task.wait(1)
    end
end)

--==================================================
-- TELEPORT TAB
--==================================================
Teleport:AddLabel("🌀 Teleport").TextSize = 21

local tpLocations = {
    ["Spawn"]            = Vector3.new(-230, 8, -102),
    ["Jungle Gym"]       = Vector3.new(-8652, 45, 2088),
    ["Industrial Gym"]   = Vector3.new(-5492, 81, 4644),
    ["Legends Gym"]      = Vector3.new(4532, 1025, -4002),
    ["Mythical Gym"]     = Vector3.new(2486, 31, 847),
    ["Frost Gym"]        = Vector3.new(-2917, 42, -211),
    ["Muscle King Gym"]  = Vector3.new(-8771, 85, -5830),
    ["Tiny Rock"]        = Vector3.new(18, 5, 2093),
    ["Starter Rock"]     = Vector3.new(182, 5, -151),
    ["Frost Rock"]       = Vector3.new(-2590, 5, -241),
    ["Mythical Rock"]    = Vector3.new(2224, 5, 1251),
    ["Eternal Rock"]     = Vector3.new(-7223, 5, -1259),
    ["Legend Rock"]      = Vector3.new(4141, 989, -4029),
    ["Muscle King Rock"] = Vector3.new(-9040, 6, -6057),
    ["Jungle Rock"]      = Vector3.new(-7706, 4, 2918),
}

for name, pos in pairs(tpLocations) do
    Teleport:AddButton("📍 " .. name, function()
        local char = LocalPlayer.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            char.HumanoidRootPart.CFrame = CFrame.new(pos)
        end
    end)
end

--==================================================
-- MISC TAB
--==================================================
Misc:AddLabel("🎮 MISC").TextSize = 21

Misc:AddSwitch("🔒 Lock Position", function(Value)
    local player = game:GetService("Players").LocalPlayer
    if Value then
        local character = player.Character
        if not character then return end
        local root = character:FindFirstChild("HumanoidRootPart")
        if not root then return end
        local savedPosition = root.Position
        if _G.LockPositionConnection then _G.LockPositionConnection:Disconnect() end
        _G.LockPositionConnection = RunService.Heartbeat:Connect(function()
            if not Value then return end
            local cc = player.Character
            local cr = cc and cc:FindFirstChild("HumanoidRootPart")
            if cr then
                cr.CFrame = CFrame.new(savedPosition) * (cr.CFrame - cr.Position)
                cr.AssemblyLinearVelocity = Vector3.zero
            end
        end)
    elseif _G.LockPositionConnection then
        _G.LockPositionConnection:Disconnect()
        _G.LockPositionConnection = nil
    end
end)

Misc:AddButton("⚡ Anti Lag", function()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") or obj:IsA("Smoke") or obj:IsA("Fire") or obj:IsA("Sparkles") then
            obj.Enabled = false
        elseif obj:IsA("PostEffect") then
            obj.Enabled = false
        end
    end
    for _, obj in ipairs(Lighting:GetDescendants()) do
        if obj:IsA("PostEffect") then obj.Enabled = false end
    end
    pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
end)

Misc:AddSwitch("🥚 Auto Eat Egg 30min", function(Value)
    _G.AutoEatEgg = Value
    if not Value then return end
    task.spawn(function()
        while _G.AutoEatEgg do
            local Player = game:GetService("Players").LocalPlayer
            local Backpack = Player:FindFirstChild("Backpack")
            local Character = Player.Character
            if Backpack and Character then
                local Egg = nil
                for _, item in ipairs(Backpack:GetChildren()) do
                    if item:IsA("Tool") and string.find(string.lower(item.Name), "egg") then
                        Egg = item; break
                    end
                end
                if Egg then
                    local Humanoid = Character:FindFirstChildOfClass("Humanoid")
                    if Humanoid then
                        Humanoid:EquipTool(Egg)
                        task.wait(0.5); Egg:Activate(); task.wait(0.5)
                        local PlayerGui = Player:FindFirstChild("PlayerGui")
                        if PlayerGui then
                            for _, obj in ipairs(PlayerGui:GetDescendants()) do
                                if obj:IsA("TextButton") then
                                    local text = string.lower(obj.Text or "")
                                    if text == "evet" or text == "yes" then
                                        pcall(function() obj:Activate() end); break
                                    end
                                end
                            end
                        end
                    end
                end
            end
            task.wait(1800)
        end
    end)
end)

Misc:AddSwitch("📏 Auto Size 2", function(bool)
    _G.AutoSize2 = bool
    if bool then
        task.spawn(function()
            while _G.AutoSize2 do
                pcall(function()
                    ReplicatedStorage.rEvents.changeSpeedSizeRemote:InvokeServer("changeSize", 2)
                end)
                task.wait(0.1)
            end
        end)
    end
end, "Size 2")

Misc:AddTextBox("⚡️ Set Speed", function(Value)
    local Speed = tonumber(Value)
    if Speed then _G.SetSpeedValue = Speed end
end)

Misc:AddSwitch("⚡️ Set Speed", function(Value)
    _G.SetSpeedEnabled = Value
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    if Humanoid then
        Humanoid.WalkSpeed = Value and (_G.SetSpeedValue or 16) or 16
    end
end)

Misc:AddTextBox("📏 Set Size", function(Value)
    local Size = tonumber(Value)
    if Size then _G.SetSizeValue = Size end
end)

Misc:AddSwitch("📏 Set Size", function(Value)
    _G.SetSizeEnabled = Value
    local Character = LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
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

local function claimChests()
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if root then
        local oldCF = root.CFrame
        local chests = {
            Vector3.new(42.25, 1.5, 408.91),
            Vector3.new(-138.43, 1.5, -276.86),
            Vector3.new(-2569.81, 1.5, -554.07),
            Vector3.new(2206.88, 1.5, 910.50),
            Vector3.new(-6713.64, 1.5, -1456.67),
            Vector3.new(4666.53, 995.0, -3692.08),
            Vector3.new(-7913.11, -1.5, 3019.15)
        }
        for _, pos in ipairs(chests) do
            root.CFrame = CFrame.new(pos)
            task.wait(0.05)
        end
        root.CFrame = oldCF
    end
end
Misc:AddButton("📦 Auto Claim Chest", claimChests)

local blockedFrames = {
    "strengthFrame", "durabilityFrame", "agilityFrame",
    "evilKarmaFrame", "goodKarmaFrame",
}

Misc:AddSwitch("👁️‍🗨️ Hide All Frames", function(bool)
    if bool then
        for _, name in ipairs(blockedFrames) do
            local frame = replicatedStorage:FindFirstChild(name)
            if frame and frame:IsA("GuiObject") then frame.Visible = false end
        end
        if not _G.frameMonitorConnection2 then
            _G.frameMonitorConnection2 = replicatedStorage.ChildAdded:Connect(function(child)
                for _, name in ipairs(blockedFrames) do
                    if child.Name == name and child:IsA("GuiObject") then
                        child.Visible = false
                    end
                end
            end)
        end
    else
        for _, name in ipairs(blockedFrames) do
            local frame = replicatedStorage:FindFirstChild(name)
            if frame and frame:IsA("GuiObject") then frame.Visible = true end
        end
        if _G.frameMonitorConnection2 then
            _G.frameMonitorConnection2:Disconnect()
            _G.frameMonitorConnection2 = nil
        end
    end
end)

Misc:AddSwitch("🎰 Auto Fortune Wheel", function(Value)
    _G.autoFortuneWheelActive = Value
    if Value then
        task.spawn(function()
            while _G.autoFortuneWheelActive do
                pcall(function()
                    local wheelRemote = ReplicatedStorage.rEvents:FindFirstChild("openFortuneWheelRemote")
                    local wheelChance = ReplicatedStorage:FindFirstChild("shared")
                        and ReplicatedStorage.shared:FindFirstChild("catalogs")
                        and ReplicatedStorage.shared.catalogs:FindFirstChild("fortuneWheelChances")
                        and ReplicatedStorage.shared.catalogs.fortuneWheelChances:FindFirstChild("Fortune Wheel")
                    if wheelRemote and wheelChance then
                        wheelRemote:InvokeServer("openFortuneWheel", wheelChance)
                    end
                end)
                task.wait(0.5)
            end
        end)
    end
end)

-- ANTI AFK
local AntiAfkEnabled = false
local AntiAfkThread = nil
local AntiAfkStartTime = 0

local AntiAfkGui = Instance.new("ScreenGui")
AntiAfkGui.Name = "KryvexAntiAfk"
AntiAfkGui.ResetOnSpawn = false
AntiAfkGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
AntiAfkGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local AfkFrame = Instance.new("Frame")
AfkFrame.Size = UDim2.new(0, 190, 0, 115)
AfkFrame.Position = UDim2.new(0.5, -95, 0, 20)
AfkFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
AfkFrame.BorderSizePixel = 0
AfkFrame.Active = true
AfkFrame.Visible = false
AfkFrame.Parent = AntiAfkGui
Instance.new("UICorner", AfkFrame).CornerRadius = UDim.new(0, 10)
local AfkStroke = Instance.new("UIStroke")
AfkStroke.Color = Color3.fromRGB(255, 35, 35); AfkStroke.Thickness = 2; AfkStroke.Parent = AfkFrame

local AfkTitle = Instance.new("TextLabel")
AfkTitle.Size = UDim2.new(1, 0, 0, 30)
AfkTitle.BackgroundTransparency = 1
AfkTitle.Text = "KRYVEX // AFK"
AfkTitle.TextColor3 = Color3.fromRGB(255, 45, 45)
AfkTitle.TextSize = 17
AfkTitle.Font = Enum.Font.GothamBold
AfkTitle.Active = true
AfkTitle.Parent = AfkFrame

local AfkTimeLabel = Instance.new("TextLabel")
AfkTimeLabel.Position = UDim2.new(0, 0, 0, 29)
AfkTimeLabel.Size = UDim2.new(1, 0, 0, 30)
AfkTimeLabel.BackgroundTransparency = 1
AfkTimeLabel.Text = "00:00:00"
AfkTimeLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
AfkTimeLabel.TextSize = 21
AfkTimeLabel.Font = Enum.Font.GothamBold
AfkTimeLabel.Parent = AfkFrame

local AfkFPSLabel = Instance.new("TextLabel")
AfkFPSLabel.Position = UDim2.new(0, 5, 0, 61)
AfkFPSLabel.Size = UDim2.new(0.5, -5, 0, 25)
AfkFPSLabel.BackgroundTransparency = 1
AfkFPSLabel.Text = "FPS: 0"
AfkFPSLabel.TextColor3 = Color3.fromRGB(255, 90, 90)
AfkFPSLabel.TextSize = 14
AfkFPSLabel.Font = Enum.Font.GothamSemibold
AfkFPSLabel.Parent = AfkFrame

local AfkMSLabel = Instance.new("TextLabel")
AfkMSLabel.Position = UDim2.new(0.5, 0, 0, 61)
AfkMSLabel.Size = UDim2.new(0.5, -5, 0, 25)
AfkMSLabel.BackgroundTransparency = 1
AfkMSLabel.Text = "MS: 0"
AfkMSLabel.TextColor3 = Color3.fromRGB(255, 90, 90)
AfkMSLabel.TextSize = 14
AfkMSLabel.Font = Enum.Font.GothamSemibold
AfkMSLabel.Parent = AfkFrame

local AfkStatus = Instance.new("TextLabel")
AfkStatus.Position = UDim2.new(0, 0, 0, 87)
AfkStatus.Size = UDim2.new(1, 0, 0, 22)
AfkStatus.BackgroundTransparency = 1
AfkStatus.Text = "● ACTIVE"
AfkStatus.TextColor3 = Color3.fromRGB(255, 45, 45)
AfkStatus.TextSize = 12
AfkStatus.Font = Enum.Font.Gotham
AfkStatus.Parent = AfkFrame

local Dragging, DragInput, DragStart, StartPosition = false, nil, nil, nil
local function UpdateDrag(Input)
    if not Dragging then return end
    local Delta = Input.Position - DragStart
    AfkFrame.Position = UDim2.new(StartPosition.X.Scale, StartPosition.X.Offset + Delta.X, StartPosition.Y.Scale, StartPosition.Y.Offset + Delta.Y)
end
local function StartDrag(Input)
    if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
        Dragging = true; DragStart = Input.Position; StartPosition = AfkFrame.Position; DragInput = Input
        Input.Changed:Connect(function()
            if Input.UserInputState == Enum.UserInputState.End then Dragging = false; DragInput = nil end
        end)
    end
end
AfkFrame.InputBegan:Connect(StartDrag); AfkTitle.InputBegan:Connect(StartDrag)
AfkTimeLabel.InputBegan:Connect(StartDrag); AfkFPSLabel.InputBegan:Connect(StartDrag)
AfkMSLabel.InputBegan:Connect(StartDrag); AfkStatus.InputBegan:Connect(StartDrag)
UserInputService.InputChanged:Connect(function(Input)
    if Input == DragInput or Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch then
        UpdateDrag(Input)
    end
end)

local FPS, FrameCount, LastFPSTime = 0, 0, os.clock()
RunService.RenderStepped:Connect(function()
    FrameCount += 1
    local Now = os.clock()
    if Now - LastFPSTime >= 1 then
        FPS = FrameCount; FrameCount = 0; LastFPSTime = Now
        if AntiAfkEnabled then AfkFPSLabel.Text = "FPS: " .. FPS end
    end
end)

local function GetPing()
    local Ping = 0
    pcall(function()
        local Network = StatsService:FindFirstChild("Network")
        if Network then
            local ServerStats = Network:FindFirstChild("ServerStatsItem")
            if ServerStats then
                local DataPing = ServerStats:FindFirstChild("Data Ping")
                if DataPing then Ping = math.floor(DataPing:GetValue()) end
            end
        end
    end)
    return Ping
end

task.spawn(function()
    while true do
        task.wait(1)
        if AntiAfkEnabled then
            local Elapsed = math.floor(os.clock() - AntiAfkStartTime)
            local Days = math.floor(Elapsed / 86400)
            local Hours = math.floor((Elapsed % 86400) / 3600)
            local Minutes = math.floor((Elapsed % 3600) / 60)
            local Seconds = Elapsed % 60
            if Days > 0 then
                AfkTimeLabel.Text = string.format("%02d:%02d:%02d:%02d", Days, Hours, Minutes, Seconds)
            else
                AfkTimeLabel.Text = string.format("%02d:%02d:%02d", Hours, Minutes, Seconds)
            end
            AfkMSLabel.Text = "MS: " .. GetPing()
        end
    end
end)

Misc:AddSwitch("⏰ Anti Afk", function(Value)
    AntiAfkEnabled = Value
    AfkFrame.Visible = Value
    if Value then
        AntiAfkStartTime = os.clock()
        AfkTimeLabel.Text = "00:00:00"; AfkFPSLabel.Text = "FPS: " .. FPS
        AfkMSLabel.Text = "MS: " .. GetPing(); AfkStatus.Text = "● ACTIVE"
        if AntiAfkThread then task.cancel(AntiAfkThread) end
        AntiAfkThread = task.spawn(function()
            while AntiAfkEnabled do
                task.wait(600)
                if AntiAfkEnabled then
                    pcall(function()
                        local Camera = workspace.CurrentCamera
                        if Camera then
                            local Viewport = Camera.ViewportSize
                            local X = Viewport.X / 2; local Y = Viewport.Y / 2
                            VirtualInputManager:SendMouseButtonEvent(X, Y, 0, true, game, 0)
                            task.wait(0.1)
                            VirtualInputManager:SendMouseButtonEvent(X, Y, 0, false, game, 0)
                        end
                    end)
                end
            end
        end)
    else
        AfkStatus.Text = "● DISABLED"
        if AntiAfkThread then task.cancel(AntiAfkThread); AntiAfkThread = nil end
    end
end)

local FPSBoostEnabled = false
Misc:AddButton("⚡ FPS Boost", function()
    local Terrain = workspace:FindFirstChildOfClass("Terrain")
    FPSBoostEnabled = not FPSBoostEnabled
    if FPSBoostEnabled then
        pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
        for _, v in ipairs(Lighting:GetChildren()) do
            if v:IsA("PostEffect") then v.Enabled = false end
        end
        if Terrain then
            pcall(function()
                Terrain.WaterWaveSize = 0; Terrain.WaterWaveSpeed = 0
                Terrain.WaterReflectance = 0; Terrain.WaterTransparency = 1
                Terrain.Decoration = false
            end)
        end
        for _, v in ipairs(Workspace:GetDescendants()) do
            if v:IsA("BasePart") then pcall(function() v.CastShadow = false end) end
        end
    else
        pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Automatic end)
        for _, v in ipairs(Lighting:GetChildren()) do
            if v:IsA("PostEffect") then v.Enabled = true end
        end
        for _, v in ipairs(Workspace:GetDescendants()) do
            if v:IsA("BasePart") then pcall(function() v.CastShadow = true end) end
        end
    end
end)

Misc:AddButton("👻 Hide Effects", function()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") or obj:IsA("Smoke") or obj:IsA("Fire") or obj:IsA("Sparkles") then
            obj.Enabled = false
        end
    end
    for _, obj in ipairs(Lighting:GetDescendants()) do
        if obj:IsA("PostEffect") then obj.Enabled = false end
    end
end)

Misc:AddLabel(" 🌦️ Change Time ")
local timeDropdown = Misc:AddDropdown("Change Time", function(selection)
    if selection == "Night" then Lighting.ClockTime = 0
    elseif selection == "Day" then Lighting.ClockTime = 12
    elseif selection == "Midnight" then Lighting.ClockTime = 6 end
    StarterGui:SetCore("SendNotification", {
        Title = "Changed Time", Text = "the time has been changed: " .. selection, Duration = 0
    })
end)
timeDropdown:Add("Night"); timeDropdown:Add("Day"); timeDropdown:Add("Midnight")

Misc:AddButton("💎 Gamepass AutoLift", function()
    local gamepassFolder = ReplicatedStorage.gamepassIds
    for _, gamepass in pairs(gamepassFolder:GetChildren()) do
        local value = Instance.new("IntValue")
        value.Name = gamepass.Name; value.Value = gamepass.Value
        value.Parent = LocalPlayer.ownedGamepasses
    end
end, "🔓 Unlock AutoLift Pass")

local function createParts()
    local character = LocalPlayer.Character
    if not character then return end
    local hrp = character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local waterPart = Instance.new("Part")
    waterPart.Name = "WaterWalkPart"
    waterPart.Size = Vector3.new(10, 1, 10)
    waterPart.Transparency = 1
    waterPart.CanCollide = true
    waterPart.Anchored = true
    waterPart.Parent = workspace
    waterPart.CFrame = CFrame.new(hrp.Position.X, 0.5, hrp.Position.Z)
    _G.WaterWalkConnection = RunService.Heartbeat:Connect(function()
        if character and character:FindFirstChild("HumanoidRootPart") then
            local pos = character.HumanoidRootPart.Position
            waterPart.CFrame = CFrame.new(pos.X, 0.5, pos.Z)
        end
    end)
end
local function makePartsWalkthrough()
    if _G.WaterWalkConnection then
        _G.WaterWalkConnection:Disconnect()
        _G.WaterWalkConnection = nil
    end
    local part = workspace:FindFirstChild("WaterWalkPart")
    if part then part:Destroy() end
end

Misc:AddSwitch("🌊 Full Walk on Water", function(bool)
    if bool then createParts() else makePartsWalkthrough() end
end)

Misc:AddButton("🔄 Rejoin Game", function()
    local ScreenGui = Instance.new("ScreenGui")
    local Frame2 = Instance.new("Frame")
    local TextLabel = Instance.new("TextLabel")
    local YesButton = Instance.new("TextButton")
    local NoButton = Instance.new("TextButton")
    ScreenGui.Parent = game:GetService("CoreGui")
    ScreenGui.Name = "RejoinConfirm"
    Frame2.Parent = ScreenGui
    Frame2.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    Frame2.Position = UDim2.new(0.5, -125, 0.5, -75)
    Frame2.Size = UDim2.new(0, 250, 0, 150)
    Frame2.BorderSizePixel = 0
    Frame2.Active = true; Frame2.Draggable = true
    Instance.new("UICorner", Frame2).CornerRadius = UDim.new(0, 10)
    TextLabel.Parent = Frame2
    TextLabel.BackgroundTransparency = 1
    TextLabel.Position = UDim2.new(0, 10, 0, 20)
    TextLabel.Size = UDim2.new(0, 230, 0, 50)
    TextLabel.Font = Enum.Font.GothamBold
    TextLabel.Text = "Are you sure you want to rejoin?"
    TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    TextLabel.TextSize = 16; TextLabel.TextWrapped = true
    YesButton.Parent = Frame2
    YesButton.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
    YesButton.Position = UDim2.new(0, 25, 0, 90)
    YesButton.Size = UDim2.new(0, 85, 0, 35)
    YesButton.Font = Enum.Font.GothamBold
    YesButton.Text = "YES"; YesButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    YesButton.TextSize = 14
    Instance.new("UICorner", YesButton).CornerRadius = UDim.new(0, 6)
    NoButton.Parent = Frame2
    NoButton.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
    NoButton.Position = UDim2.new(0, 140, 0, 90)
    NoButton.Size = UDim2.new(0, 85, 0, 35)
    NoButton.Font = Enum.Font.GothamBold
    NoButton.Text = "NO"; NoButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    NoButton.TextSize = 14
    Instance.new("UICorner", NoButton).CornerRadius = UDim.new(0, 6)
    YesButton.MouseButton1Click:Connect(function()
        game:GetService("TeleportService"):Teleport(game.PlaceId, LocalPlayer)
    end)
    NoButton.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)
end)

Misc:AddSwitch("🧱 Anti Knockback", function(Value)
    local char = workspace:FindFirstChild(LocalPlayer.Name)
    if not char then return end
    local rootPart = char:FindFirstChild("HumanoidRootPart")
    if not rootPart then return end
    if Value then
        local bv = Instance.new("BodyVelocity")
        bv.MaxForce = Vector3.new(100000, 0, 100000)
        bv.Velocity = Vector3.zero; bv.P = 1250; bv.Parent = rootPart
    else
        local existingVelocity = rootPart:FindFirstChild("BodyVelocity")
        if existingVelocity and existingVelocity.MaxForce == Vector3.new(100000, 0, 100000) then
            existingVelocity:Destroy()
        end
    end
end)

local noclipEnabled, noclipConnection = false, nil
local function startNoclip()
    if noclipConnection then noclipConnection:Disconnect() end
    noclipConnection = RunService.Stepped:Connect(function()
        if noclipEnabled and LocalPlayer.Character then
            for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = false end
            end
        end
    end)
end

Misc:AddSwitch("👻 No Clip", function(bool)
    noclipEnabled = bool
    if noclipEnabled then startNoclip()
    else
        if noclipConnection then noclipConnection:Disconnect(); noclipConnection = nil end
        if LocalPlayer.Character then
            for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = true end
            end
        end
    end
end)
LocalPlayer.CharacterAdded:Connect(function()
    if noclipEnabled then task.wait(0.1); startNoclip() end
end)

--==================================================
-- EXTRA TAB (NEW)
--==================================================
local Extra = window:AddTab("Extra")

--==================================================
-- AUTO EGG EATER - SEPARATE TOGGLES
--==================================================
Extra:AddLabel("🍳 Auto Egg Eater").TextSize = 21
Extra:AddLabel("Select your preferred egg eating interval below").TextSize = 14

_G.EggTimers = _G.EggTimers or {}

local eggTimes = {
    {minutes = 30,  label = "🥚 Eat Egg Every 30 Minutes"},
    {minutes = 60,  label = "🥚 Eat Egg Every 60 Minutes"},
    {minutes = 90,  label = "🥚 Eat Egg Every 90 Minutes"},
    {minutes = 120, label = "🥚 Eat Egg Every 120 Minutes"},
    {minutes = 150, label = "🥚 Eat Egg Every 150 Minutes"},
    {minutes = 180, label = "🥚 Eat Egg Every 180 Minutes"},
    {minutes = 210, label = "🥚 Eat Egg Every 210 Minutes"},
    {minutes = 240, label = "🥚 Eat Egg Every 240 Minutes"},
}

local function eatEgg()
    local Player = game:GetService("Players").LocalPlayer
    local Backpack = Player:FindFirstChild("Backpack")
    local Character = Player.Character
    if not Backpack or not Character then return end
    local Egg = nil
    for _, item in ipairs(Backpack:GetChildren()) do
        if item:IsA("Tool") and string.find(string.lower(item.Name), "egg") then
            Egg = item
            break
        end
    end
    if not Egg then return end
    local Humanoid = Character:FindFirstChildOfClass("Humanoid")
    if not Humanoid then return end
    Humanoid:EquipTool(Egg)
    task.wait(0.5)
    Egg:Activate()
    task.wait(0.5)
    local PlayerGui = Player:FindFirstChild("PlayerGui")
    if PlayerGui then
        for _, obj in ipairs(PlayerGui:GetDescendants()) do
            if obj:IsA("TextButton") then
                local text = string.lower(obj.Text or "")
                if text == "evet" or text == "yes" then
                    pcall(function() obj:Activate() end)
                    break
                end
            end
        end
    end
end

for _, eggData in ipairs(eggTimes) do
    local minutes = eggData.minutes
    _G.EggTimers[minutes] = false
    Extra:AddSwitch(eggData.label, function(Value)
        _G.EggTimers[minutes] = Value
        if Value then
            task.spawn(function()
                while _G.EggTimers[minutes] do
                    eatEgg()
                    task.wait(minutes * 60)
                end
            end)
        end
    end)
end

--==================================================
-- WHEEL & ENERGY INFO
--==================================================
Extra:AddLabel("----------------------------")
Extra:AddLabel("🎰 Wheel & Energy Info").TextSize = 21

local wheelLabel = Extra:AddLabel("🎡 Wheel Spins Left: 0")
local energyLabel = Extra:AddLabel("⚡ Energy Drinks: 0")
local eggCountLabel = Extra:AddLabel("🥚 Egg Count: 0")

task.spawn(function()
    while true do
        pcall(function()
            local lp = game:GetService("Players").LocalPlayer

            -- Wheel spins
            local wheelChance = 0
            local shared = game:GetService("ReplicatedStorage"):FindFirstChild("shared")
            if shared then
                local catalogs = shared:FindFirstChild("catalogs")
                if catalogs then
                    local fortuneWheel = catalogs:FindFirstChild("fortuneWheelChances")
                    if fortuneWheel then
                        local wheel = fortuneWheel:FindFirstChild("Fortune Wheel")
                        if wheel then
                            wheelChance = wheel.Value or 0
                        end
                    end
                end
            end
            if wheelChance == 0 then
                wheelChance = lp:GetAttribute("FortuneWheelSpins") or 0
            end
            wheelLabel.Text = "🎡 Wheel Spins Left: " .. tostring(wheelChance)

            -- Energy drinks
            local energyCount = 0
            local backpack = lp:FindFirstChild("Backpack")
            if backpack then
                for _, item in ipairs(backpack:GetChildren()) do
                    if item:IsA("Tool") then
                        local name = string.lower(item.Name)
                        if string.find(name, "energy") or string.find(name, "drink") then
                            energyCount = energyCount + 1
                        end
                    end
                end
            end
            energyLabel.Text = "⚡ Energy Drinks: " .. energyCount

            -- Egg count
            local eggCount = 0
            if backpack then
                for _, item in ipairs(backpack:GetChildren()) do
                    if item:IsA("Tool") and string.find(string.lower(item.Name), "egg") then
                        eggCount = eggCount + 1
                    end
                end
            end
            eggCountLabel.Text = "🥚 Egg Count: " .. eggCount
        end)
        task.wait(2)
    end
end)

--==================================================
-- DATE & TIME
--==================================================
Extra:AddLabel("----------------------------")
Extra:AddLabel("📅 Date & Time").TextSize = 21

local dateLabel = Extra:AddLabel("📅 Date: --")
local timeLabel = Extra:AddLabel("🕐 Time: --")
local dayLabel = Extra:AddLabel("📆 Day: --")
local holidayLabel = Extra:AddLabel("🎊 Days Until New Year: --")

task.spawn(function()
    while true do
        local now = os.date("*t")
        local dayNames = {
            "Sunday", "Monday", "Tuesday", "Wednesday",
            "Thursday", "Friday", "Saturday"
        }
        local monthNames = {
            "January", "February", "March", "April", "May", "June",
            "July", "August", "September", "October", "November", "December"
        }
        dateLabel.Text = string.format("📅 Date: %d %s %d", now.day, monthNames[now.month], now.year)
        timeLabel.Text = string.format("🕐 Time: %02d:%02d:%02d", now.hour, now.min, now.sec)
        dayLabel.Text = "📆 Day: " .. dayNames[now.wday]

        local currentTime = os.time()
        local currentYear = tonumber(os.date("%Y"))
        local newYear = os.time({year = currentYear + 1, month = 1, day = 1, hour = 0, min = 0, sec = 0})
        local diff = math.floor((newYear - currentTime) / 86400)
        holidayLabel.Text = "🎊 Days Until New Year: " .. diff

        task.wait(1)
    end
end)

--==================================================
-- ANTI AFK (ENHANCED PANEL)
--==================================================
Extra:AddLabel("----------------------------")
Extra:AddLabel("⏰ Anti AFK (Enhanced)").TextSize = 21

local AntiAfk2Enabled = false
local AntiAfk2StartTime = 0
local AntiAfk2Thread = nil
local AntiAfk2Frame = nil
local AntiAfk2FPS = 0

local function getPing()
    local ping = 0
    pcall(function()
        local network = StatsService:FindFirstChild("Network")
        if network then
            local serverStats = network:FindFirstChild("ServerStatsItem")
            if serverStats then
                local dataPing = serverStats:FindFirstChild("Data Ping")
                if dataPing then
                    ping = math.floor(dataPing:GetValue())
                end
            end
        end
    end)
    return ping
end

local function createAntiAfkPanel()
    if AntiAfk2Frame then
        AntiAfk2Frame:Destroy()
        AntiAfk2Frame = nil
    end

    local CoreGuiSvc = game:GetService("CoreGui")
    local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")

    pcall(function()
        if CoreGuiSvc:FindFirstChild("KryvexAFK_Extra") then
            CoreGuiSvc:FindFirstChild("KryvexAFK_Extra"):Destroy()
        end
        if PlayerGui and PlayerGui:FindFirstChild("KryvexAFK_Extra") then
            PlayerGui:FindFirstChild("KryvexAFK_Extra"):Destroy()
        end
    end)

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "KryvexAFK_Extra"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true

    local ok = pcall(function() ScreenGui.Parent = CoreGuiSvc end)
    if not ok or not ScreenGui.Parent then
        ScreenGui.Parent = PlayerGui
    end

    local MainFrame = Instance.new("Frame")
    MainFrame.Name = "MainFrame"
    MainFrame.Size = UDim2.new(0, 248, 0, 162)
    MainFrame.Position = UDim2.new(1, -268, 0, 24)
    MainFrame.BackgroundColor3 = Color3.fromRGB(26, 8, 10)
    MainFrame.BorderSizePixel = 0
    MainFrame.Active = true
    MainFrame.Draggable = true
    MainFrame.Parent = ScreenGui
    AntiAfk2Frame = MainFrame

    local MainCorner = Instance.new("UICorner")
    MainCorner.CornerRadius = UDim.new(0, 10)
    MainCorner.Parent = MainFrame

    local MainStroke = Instance.new("UIStroke")
    MainStroke.Color = Color3.fromRGB(235, 38, 52)
    MainStroke.Thickness = 1.8
    MainStroke.Parent = MainFrame

    local Header = Instance.new("Frame")
    Header.Name = "Header"
    Header.Size = UDim2.new(1, 0, 0, 34)
    Header.BackgroundColor3 = Color3.fromRGB(145, 16, 26)
    Header.BorderSizePixel = 0
    Header.Parent = MainFrame

    local HeaderCorner = Instance.new("UICorner")
    HeaderCorner.CornerRadius = UDim.new(0, 10)
    HeaderCorner.Parent = Header

    local HeaderFix = Instance.new("Frame")
    HeaderFix.Size = UDim2.new(1, 0, 0, 10)
    HeaderFix.Position = UDim2.new(0, 0, 1, -10)
    HeaderFix.BackgroundColor3 = Color3.fromRGB(145, 16, 26)
    HeaderFix.BorderSizePixel = 0
    HeaderFix.Parent = Header

    local HeaderGradient = Instance.new("UIGradient")
    HeaderGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(210, 25, 38)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(115, 12, 20))
    })
    HeaderGradient.Rotation = 0
    HeaderGradient.Parent = Header
    HeaderGradient:Clone().Parent = HeaderFix

    local StatusDot = Instance.new("Frame")
    StatusDot.Size = UDim2.new(0, 8, 0, 8)
    StatusDot.Position = UDim2.new(0, 10, 0, 13)
    StatusDot.BackgroundColor3 = Color3.fromRGB(50, 255, 50)
    StatusDot.BorderSizePixel = 0
    StatusDot.Parent = Header
    local DotCorner = Instance.new("UICorner")
    DotCorner.CornerRadius = UDim.new(1, 0)
    DotCorner.Parent = StatusDot

    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, -30, 1, 0)
    Title.Position = UDim2.new(0, 24, 0, 0)
    Title.BackgroundTransparency = 1
    Title.Text = "KRYVEX // AFK"
    Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    Title.TextSize = 14
    Title.Font = Enum.Font.GothamBold
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.Parent = Header

    local TimeLabel = Instance.new("TextLabel")
    TimeLabel.Name = "TimeLabel"
    TimeLabel.Size = UDim2.new(1, -20, 0, 40)
    TimeLabel.Position = UDim2.new(0, 10, 0, 44)
    TimeLabel.BackgroundTransparency = 1
    TimeLabel.Text = "00:00:00"
    TimeLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    TimeLabel.TextSize = 28
    TimeLabel.Font = Enum.Font.GothamBold
    TimeLabel.Parent = MainFrame

    local InfoFrame = Instance.new("Frame")
    InfoFrame.Size = UDim2.new(1, -20, 0, 20)
    InfoFrame.Position = UDim2.new(0, 10, 0, 88)
    InfoFrame.BackgroundTransparency = 1
    InfoFrame.Parent = MainFrame

    local FPSLabel = Instance.new("TextLabel")
    FPSLabel.Name = "FPSLabel"
    FPSLabel.Size = UDim2.new(0.5, 0, 1, 0)
    FPSLabel.BackgroundTransparency = 1
    FPSLabel.Text = "FPS: 0"
    FPSLabel.TextColor3 = Color3.fromRGB(255, 90, 90)
    FPSLabel.TextSize = 13
    FPSLabel.Font = Enum.Font.GothamSemibold
    FPSLabel.TextXAlignment = Enum.TextXAlignment.Left
    FPSLabel.Parent = InfoFrame

    local MSLabel = Instance.new("TextLabel")
    MSLabel.Name = "MSLabel"
    MSLabel.Size = UDim2.new(0.5, 0, 1, 0)
    MSLabel.Position = UDim2.new(0.5, 0, 0, 0)
    MSLabel.BackgroundTransparency = 1
    MSLabel.Text = "MS: 0"
    MSLabel.TextColor3 = Color3.fromRGB(255, 90, 90)
    MSLabel.TextSize = 13
    MSLabel.Font = Enum.Font.GothamSemibold
    MSLabel.TextXAlignment = Enum.TextXAlignment.Right
    MSLabel.Parent = InfoFrame

    local StatusLabel = Instance.new("TextLabel")
    StatusLabel.Name = "StatusLabel"
    StatusLabel.Size = UDim2.new(1, -20, 0, 20)
    StatusLabel.Position = UDim2.new(0, 10, 0, 112)
    StatusLabel.BackgroundTransparency = 1
    StatusLabel.Text = "● ACTIVE"
    StatusLabel.TextColor3 = Color3.fromRGB(50, 255, 50)
    StatusLabel.TextSize = 12
    StatusLabel.Font = Enum.Font.Gotham
    StatusLabel.TextXAlignment = Enum.TextXAlignment.Center
    StatusLabel.Parent = MainFrame

    -- FPS counter
    local FrameCount = 0
    local LastTime = os.clock()
    RunService.RenderStepped:Connect(function()
        if not AntiAfk2Enabled then return end
        FrameCount = FrameCount + 1
        local now = os.clock()
        if now - LastTime >= 1 then
            AntiAfk2FPS = FrameCount
            FrameCount = 0
            LastTime = now
        end
    end)

    -- Timer updater
    task.spawn(function()
        while AntiAfk2Enabled and AntiAfk2Frame do
            local elapsed = math.floor(os.clock() - AntiAfk2StartTime)
            local hours = math.floor(elapsed / 3600)
            local minutes = math.floor((elapsed % 3600) / 60)
            local seconds = elapsed % 60
            if AntiAfk2Frame and AntiAfk2Frame:FindFirstChild("TimeLabel") then
                AntiAfk2Frame.TimeLabel.Text = string.format("%02d:%02d:%02d", hours, minutes, seconds)
            end
            if AntiAfk2Frame and AntiAfk2Frame:FindFirstChild("FPSLabel") then
                AntiAfk2Frame.FPSLabel.Text = "FPS: " .. AntiAfk2FPS
            end
            if AntiAfk2Frame and AntiAfk2Frame:FindFirstChild("MSLabel") then
                AntiAfk2Frame.MSLabel.Text = "MS: " .. getPing()
            end
            task.wait(1)
        end
    end)
end

Extra:AddSwitch("⏰ Anti AFK (Enhanced Panel)", function(Value)
    AntiAfk2Enabled = Value
    if Value then
        AntiAfk2StartTime = os.clock()
        createAntiAfkPanel()
        if AntiAfk2Thread then task.cancel(AntiAfk2Thread) end
        AntiAfk2Thread = task.spawn(function()
            while AntiAfk2Enabled do
                task.wait(600)
                if AntiAfk2Enabled then
                    pcall(function()
                        local vu = game:GetService("VirtualUser")
                        if vu then
                            vu:CaptureController()
                            vu:ClickButton2(Vector2.new(0, 0))
                        end
                        local Camera = workspace.CurrentCamera
                        if Camera then
                            local Viewport = Camera.ViewportSize
                            local X = Viewport.X / 2
                            local Y = Viewport.Y / 2
                            VirtualInputManager:SendMouseButtonEvent(X, Y, 0, true, game, 0)
                            task.wait(0.1)
                            VirtualInputManager:SendMouseButtonEvent(X, Y, 0, false, game, 0)
                        end
                    end)
                end
            end
        end)
    else
        if AntiAfk2Thread then
            task.cancel(AntiAfk2Thread)
            AntiAfk2Thread = nil
        end
        if AntiAfk2Frame then
            AntiAfk2Frame:Destroy()
            AntiAfk2Frame = nil
        end
    end
end)

--==================================================
-- SERVER INFO
--==================================================
Extra:AddLabel("----------------------------")
Extra:AddLabel("📊 Server Info").TextSize = 21

local serverInfoLabel = Extra:AddLabel("🌐 Server: Loading...")
local playerCountLabel = Extra:AddLabel("👥 Players: 0")
local gameIdLabel = Extra:AddLabel("🎮 Game ID: 0")

task.spawn(function()
    while true do
        pcall(function()
            serverInfoLabel.Text = "🌐 Server: " .. game.JobId:sub(1, 8) .. "..."
            playerCountLabel.Text = "👥 Players: " .. #Players:GetPlayers() .. "/" .. Players.MaxPlayers
            gameIdLabel.Text = "🎮 Game ID: " .. tostring(game.PlaceId)
        end)
        task.wait(5)
    end
end)

--==================================================
-- SESSION TIME
--==================================================
Extra:AddLabel("----------------------------")
Extra:AddLabel("⏱️ Session Time").TextSize = 21

local sessionStart = os.time()
local sessionLabel = Extra:AddLabel("🕐 Session: 00:00:00")

task.spawn(function()
    while true do
        local elapsed = os.time() - sessionStart
        local hours = math.floor(elapsed / 3600)
        local minutes = math.floor((elapsed % 3600) / 60)
        local seconds = elapsed % 60
        sessionLabel.Text = string.format("🕐 Session: %02d:%02d:%02d", hours, minutes, seconds)
        task.wait(1)
    end
end)

--==================================================
-- QUICK STATS
--==================================================
Extra:AddLabel("----------------------------")
Extra:AddLabel("🎯 Quick Stats").TextSize = 21

local totalEggsLabel = Extra:AddLabel("🥚 Total Eggs: --")
local totalRebirthsLabel = Extra:AddLabel("♻️ Total Rebirths: --")
local totalStrengthLabel = Extra:AddLabel("💪 Total Strength: --")

task.spawn(function()
    while true do
        pcall(function()
            local lp = game:GetService("Players").LocalPlayer
            local ls = lp:FindFirstChild("leaderstats")
            if ls then
                if ls:FindFirstChild("Rebirths") then
                    totalRebirthsLabel.Text = "♻️ Total Rebirths: " .. formatNumber(ls.Rebirths.Value)
                end
                if ls:FindFirstChild("Strength") then
                    totalStrengthLabel.Text = "💪 Total Strength: " .. formatNumber(ls.Strength.Value)
                end
            end
            local backpack = lp:FindFirstChild("Backpack")
            local eggCount = 0
            if backpack then
                for _, item in ipairs(backpack:GetChildren()) do
                    if item:IsA("Tool") and string.find(string.lower(item.Name), "egg") then
                        eggCount = eggCount + 1
                    end
                end
            end
            totalEggsLabel.Text = "🥚 Total Eggs: " .. eggCount
        end)
        task.wait(2)
    end
end)

print("✅ Extra Tab loaded successfully!")

--==================================================
-- CREDITS TAB
--==================================================
local title = credits:AddLabel("✨ KRYVEX PAID")
title.TextColor3 = Color3.fromRGB(255, 215, 0)
local dev = credits:AddLabel("👤 Developer: WozzyLaco🏴")
dev.TextColor3 = Color3.fromRGB(255, 50, 50)
credits:AddLabel("--------------------------")
local thanks = credits:AddLabel("🤝 Special Thanks to: Halis & Henne & RuLing")
thanks.TextColor3 = Color3.fromRGB(0, 255, 255)
local support = credits:AddLabel("❤️ Thanks for the support!")
support.TextColor3 = Color3.fromRGB(255, 105, 180)
credits:AddLabel("--------------------------")
local useMsg = credits:AddLabel("🙏 Thank you for using Kryvex Hub!")
useMsg.TextColor3 = Color3.fromRGB(255, 255, 255)
credits:AddLabel("👇 My Discord Server Link Here")
credits:AddButton("Discord Link", function() setclipboard("https://discord.gg/DbAU5Z6HPd") end)
credits:AddLabel(" ")
credits:AddLabel("==================================")
local bigTitle = credits:AddLabel("🚀 KRYVEX PRİVATE V2 🚀")
pcall(function() bigTitle.TextSize = 25; bigTitle.Font = Enum.Font.GothamBold end)
task.spawn(function()
    while true do
        for i = 0, 1, 0.01 do
            bigTitle.TextColor3 = Color3.fromHSV(i, 1, 1)
            task.wait()
        end
    end
end)
credits:AddLabel("==================================")
