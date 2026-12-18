--[[
    Virex - Loader
    by Wozzy @wozzylaco
]]
local KeySystem = {}
KeySystem.__index = KeySystem

local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local MarketplaceService = game:GetService("MarketplaceService")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local Player = Players.LocalPlayer

local isVerifying = false

-- THEME VARIABLES
local SelectedThemeColor = Color3.fromRGB(220, 20, 20)
local SelectedThemeName = "Crimson"
local IsRainbow = false
local IsChristmas = false

local MinimizedImageId = "rbxassetid://87864407653342"

-- SUPPORTED GAMES LIST (Used by both Key System counter/check & Loader)
local SupportedGamesList = {
    {
        Name = "Muscle Legends",
        PlaceId = 3623096087,
        URL = "https://github.com/bababapro/Denemee/raw/refs/heads/main/obfuscated_Virex%20ml%203.min.lua.txt"
    },
    {
        Name = "Broken Bones IV",
        PlaceId = 2551991523,
        URL = "https://github.com/bababapro/Denemee/raw/refs/heads/main/Broken_bones.goofyscator.lua.txt"
    },
    {
        Name = "Sell A Lemons",
        PlaceId = 0,
        URL = "https://github.com/WozzyLaco/Kryvex-Public/raw/refs/heads/main/obfuscated_Rayfield_Sell_a_Lemon.lua_2.txt"
    },
    {
        Name = "+1 Speed Monkey Escape",
        PlaceId = 0,
        URL = "https://github.com/WozzyLaco/Kryvex-Public/raw/refs/heads/main/obfuscated_1.txt"
    },
    {
        Name = "Survive A Million Monkeys",
        PlaceId = 0,
        URL = "https://github.com/WozzyLaco/Kryvex-Public/raw/refs/heads/main/obfuscated_Monkey.txt"
    },
    {
        Name = "Evade",
        PlaceId = 9872472334,
        URL = "https://github.com/WozzyLaco/Kryvex-Public/raw/refs/heads/main/obfuscated_evade.txt"
    },
    {
        Name = "Lumber Tycoon 2",
        PlaceId = 13822889,
        URL = "https://github.com/WozzyLaco/Kryvex-Public/raw/refs/heads/main/obfuscated_limber_tycon_2.txt"
    },
    {
        Name = "Legends Of Speed",
        PlaceId = 3101667897,
        URL = "https://github.com/WozzyLaco/Kryvex-Public/raw/refs/heads/main/obfuscated_Kryvex_Hub_WindUI_Optimized.lua.txt"
    },
    {
        Name = "Ninja Legends",
        PlaceId = 3956818381,
        URL = "https://github.com/WozzyLaco/Kryvex-Public/raw/refs/heads/main/obfuscated_Kryvex_Hub_NinjaLegends_WindUI.lua.txt"
    },
    {
        Name = "Anime Dice",
        PlaceId = 0,
        URL = "https://github.com/WozzyLaco/Kryvex-Public/raw/refs/heads/main/obfuscated_Anime_dice.txt"
    },
    -- Yeni eklenenler
    {
        Name = "+1 Clone Evolution",
        PlaceId = 120297898552393,
        URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/1_Clone_Evulation_2.goofyscator.lua.txt"
    },
    {
        Name = "+1 Tongue Escape",
        PlaceId = 122245938604556,
        URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/1_Tongue_Espace_2.goofyscator.lua.txt"
    },
    {
        Name = "+1 Loot Evo",
        PlaceId = 96033388567901,
        URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/1_loot_Evo_6.goofyscator.lua.txt"
    },
    {
        Name = "Anti AFK",
        PlaceId = 0,
        URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/Anti_Afk_6.goofyscator.lua.txt"
    },
    {
        Name = "Avatar Catalog",
        PlaceId = 0,
        URL = "https://github.com/WozzyLaco/Kryvex-hub/raw/refs/heads/main/Avatar_catolog_4.goofyscator.lua.txt"
    },
    {
        Name = "Death Note",
        PlaceId = 0,
        URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/Death_note_5.goofyscator.lua.txt"
    },
    {
        Name = "Escape Maze For Brainrots",
        PlaceId = 136255418982514,
        URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/Espace_Maze_For_Brainrots_6.goofyscator.lua.txt"
    },
    {
        Name = "Illegal Soccer",
        PlaceId = 126987974021910,
        URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/Illegal_soccer_5.goofyscator.lua.txt"
    },
    {
        Name = "Jailbird",
        PlaceId = 14772802900,
        URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/Jailbird_4.goofyscator.lua.txt"
    },
    {
        Name = "Lucky Block",
        PlaceId = 0,
        URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/Lucky_block_4.ironbrew1.lua.txt"
    },
    {
        Name = "Kick a Lucky Block",
        PlaceId = 89469502395769,
        URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/Kick_a_luck_block.goofyscator.lua.txt"
    },
    {
        Name = "Murderers VS Sheriffs Duels",
        PlaceId = 12355337193,
        URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/Murderers_VS_Sheriffs_Duels_5.goofyscator.lua.txt"
    },
    {
        Name = "RIVALS",
        PlaceId = 17625359962,
        URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/RIVALS_5.goofyscator.lua.txt"
    },
    {
        Name = "Auto Grinder",
        PlaceId = 0,
        URL = "https://github.com/WozzyLaco/Kryvex-hub/raw/refs/heads/main/Simulator__Auto_Grinder_4.goofyscator.lua.txt"
    },
    {
        Name = "Steal a Sanrio",
        PlaceId = 0,
        URL = "https://github.com/WozzyLaco/Kryvex-hub/raw/refs/heads/main/Steal_a_sanrio_4.goofyscator.lua.txt"
    },
    {
        Name = "Street Life Remastered",
        PlaceId = 0,
        URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/Street_Life_Remastered_5.goofyscator.lua.txt"
    },
    {
        Name = "Strongman Simulator",
        PlaceId = 6766156863,
        URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/Strongman_simulator_2.goofyscator.lua.txt"
    },
    {
        Name = "TFFA",
        PlaceId = 0,
        URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/Tffa_4.goofyscator.lua.txt"
    },
    {
        Name = "Tower of Hell",
        PlaceId = 1962086868,
        URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/Tower_of_hell_2.goofyscator.lua.txt"
    },
    {
        Name = "Universal Combat",
        PlaceId = 0,
        URL = "https://github.com/WozzyLaco/Virex/raw/refs/heads/main/Universal_Combat_5.goofyscator.lua.txt"
    }
}

local function GetExecutorName()
    if identifyexecutor then
        local ok, name = pcall(identifyexecutor)
        if ok and name and tostring(name) ~= "" then
            return tostring(name)
        end
    end
    if getexecutorname then
        local ok, name = pcall(getexecutorname)
        if ok and name and tostring(name) ~= "" then
            return tostring(name)
        end
    end
    if RunService:IsStudio() then
        return "Roblox Studio"
    end
    return "Unknown"
end

local function GetPlatformName()
    if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
        return "Mobile"
    elseif UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled then
        return "Console"
    else
        return "PC / Windows"
    end
end

local function ValidateKey(inputKey, validKeys)
    for _, validKey in pairs(validKeys) do
        if inputKey == validKey then
            return true
        end
    end
    return false
end

-- 5-HOUR KEY SESSION CACHE
-- Uses executor file APIs when available. The cached key is rechecked against
-- the current key list before the key screen is skipped.
local KEY_CACHE_FILE = "Virex_KeyCache_Reset_20261218.json"
local KEY_CACHE_DURATION = 5 * 60 * 60
local ActiveKeySessionExpires = nil

local function GetCachedKeyData(validKeys)
    if not (isfile and readfile) then return nil end
    local ok, raw = pcall(function()
        if not isfile(KEY_CACHE_FILE) then return nil end
        return readfile(KEY_CACHE_FILE)
    end)
    if not ok or type(raw) ~= "string" or raw == "" then return nil end
    local decodedOk, data = pcall(function()
        return HttpService:JSONDecode(raw)
    end)
    if not decodedOk or type(data) ~= "table" then return nil end
    if type(data.key) ~= "string" or type(data.expires) ~= "number" then return nil end
    if data.expires <= os.time() or not ValidateKey(data.key, validKeys) then return nil end
    return data
end

local function GetCachedKey(validKeys)
    return GetCachedKeyData(validKeys) ~= nil
end

local function SaveCachedKey(key)
    if not writefile then return end
    local payload = {
        key = key,
        expires = os.time() + KEY_CACHE_DURATION
    }
    ActiveKeySessionExpires = payload.expires
    pcall(function()
        writefile(KEY_CACHE_FILE, HttpService:JSONEncode(payload))
    end)
end

local function Create(className, properties, parent)
    local instance = Instance.new(className)
    for property, value in pairs(properties) do
        instance[property] = value
    end
    if parent then
        instance.Parent = parent
    end
    return instance
end

local function GetGameIconUrl(placeId)
    if not placeId or tonumber(placeId) == 0 then
        return ""
    end
    return "rbxthumb://type=GameIcon&id=" .. tostring(placeId) .. "&w=150&h=150"
end

local function GetChristmasCountdownText()
    local now = os.time()
    local currentDate = os.date("*t", now)
    local targetYear = currentDate.year

    if currentDate.month == 12 and currentDate.day > 25 then
        targetYear = targetYear + 1
    end

    local christmasTime = os.time({
        year = targetYear,
        month = 12,
        day = 25,
        hour = 0,
        min = 0,
        sec = 0
    })

    local diff = christmasTime - now
    if diff <= 0 then
        return "🎄 Merry Christmas! (0d 0h 0m)"
    end

    local days = math.floor(diff / 86400)
    local hours = math.floor((diff % 86400) / 3600)
    local minutes = math.floor((diff % 3600) / 60)
    local seconds = diff % 60

    return string.format("🎄 Christmas: %dd %02dh %02dm %02ds", days, hours, minutes, seconds)
end

-- =======================================================
-- SOFT NOTIFICATION SYSTEM
-- =======================================================
local function ShowNotification(text)
    local parentGui = RunService:IsStudio() and Player.PlayerGui or (gethui and gethui() or game:GetService("CoreGui"))
    local NotifyGui = parentGui:FindFirstChild("VirexNotifyGui")
    if not NotifyGui then
        NotifyGui = Create("ScreenGui", {Name = "VirexNotifyGui", ZIndexBehavior = Enum.ZIndexBehavior.Sibling}, parentGui)
    end

    local NotifyFrame = Create("Frame", {
        Size = UDim2.new(0, 300, 0, 44),
        Position = UDim2.new(0.5, -150, 0.82, 40),
        BackgroundColor3 = Color3.fromRGB(20, 20, 25),
        BorderSizePixel = 0,
        ZIndex = 120
    }, NotifyGui)
    Create("UICorner", {CornerRadius = UDim.new(0, 8)}, NotifyFrame)
    Create("UIStroke", {Color = SelectedThemeColor, Thickness = 1.5}, NotifyFrame)

    Create("TextLabel", {
        Text = "✓",
        Size = UDim2.new(0, 24, 0, 24),
        Position = UDim2.new(0, 10, 0.5, -12),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 14,
        TextColor3 = SelectedThemeColor,
        ZIndex = 121
    }, NotifyFrame)

    Create("TextLabel", {
        Text = text,
        Size = UDim2.new(1, -45, 1, 0),
        Position = UDim2.new(0, 38, 0, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 121
    }, NotifyFrame)

    TweenService:Create(NotifyFrame, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Position = UDim2.new(0.5, -150, 0.85, 0)
    }):Play()

    task.wait(2.2)

    TweenService:Create(NotifyFrame, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Position = UDim2.new(0.5, -150, 0.82, 40),
        BackgroundTransparency = 1
    }):Play()
    task.wait(0.4)
    if NotifyFrame.Parent then NotifyFrame:Destroy() end
end

-- =======================================================
-- CHRISTMAS: TREE LIGHTS AROUND RECTANGLE, SNOW & FIREWORKS
-- =======================================================
local function CreateChristmasLightsBorder(parent, zIndexBase)
    local LightsHolder = Create("Frame", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        ZIndex = zIndexBase or 35,
        ClipsDescendants = false
    }, parent)

    -- Dark green pine wire around all 4 edges
    local wireColor = Color3.fromRGB(22, 85, 42)
    Create("Frame", {Size = UDim2.new(1, -16, 0, 2), Position = UDim2.new(0, 8, 0, 4), BackgroundColor3 = wireColor, BorderSizePixel = 0, ZIndex = zIndexBase}, LightsHolder)
    Create("Frame", {Size = UDim2.new(1, -16, 0, 2), Position = UDim2.new(0, 8, 1, -6), BackgroundColor3 = wireColor, BorderSizePixel = 0, ZIndex = zIndexBase}, LightsHolder)
    Create("Frame", {Size = UDim2.new(0, 2, 1, -16), Position = UDim2.new(0, 4, 0, 8), BackgroundColor3 = wireColor, BorderSizePixel = 0, ZIndex = zIndexBase}, LightsHolder)
    Create("Frame", {Size = UDim2.new(0, 2, 1, -16), Position = UDim2.new(1, -6, 0, 8), BackgroundColor3 = wireColor, BorderSizePixel = 0, ZIndex = zIndexBase}, LightsHolder)

    local bulbColors = {
        Color3.fromRGB(255, 50, 60),   -- Red
        Color3.fromRGB(45, 225, 115),  -- Emerald Green
        Color3.fromRGB(255, 210, 50),  -- Warm Gold
        Color3.fromRGB(55, 165, 255),  -- Ice Blue
        Color3.fromRGB(215, 75, 255)   -- Festive Purple
    }

    local bulbs = {}

    local function addBulb(pos, idx)
        local c = bulbColors[(idx % #bulbColors) + 1]

        -- Outer soft glow
        local glow = Create("Frame", {
            Size = UDim2.new(0, 16, 0, 16),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = pos,
            BackgroundColor3 = c,
            BackgroundTransparency = 0.65,
            BorderSizePixel = 0,
            ZIndex = zIndexBase + 1
        }, LightsHolder)
        Create("UICorner", {CornerRadius = UDim.new(1, 0)}, glow)

        -- Bulb core
        local bulb = Create("Frame", {
            Size = UDim2.new(0, 8, 0, 8),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = pos,
            BackgroundColor3 = c,
            BorderSizePixel = 0,
            ZIndex = zIndexBase + 2
        }, LightsHolder)
        Create("UICorner", {CornerRadius = UDim.new(1, 0)}, bulb)

        table.insert(bulbs, {bulb = bulb, glow = glow, index = idx})
    end

    local counter = 0
    -- Top & Bottom edges
    local topCount = 22
    for i = 0, topCount do
        local xScale = 0.02 + (i / topCount) * 0.96
        counter += 1
        addBulb(UDim2.new(xScale, 0, 0, 5), counter)
        counter += 1
        addBulb(UDim2.new(xScale, 0, 1, -5), counter)
    end

    -- Left & Right edges
    local sideCount = 13
    for j = 1, sideCount - 1 do
        local yScale = 0.04 + (j / sideCount) * 0.92
        counter += 1
        addBulb(UDim2.new(0, 5, yScale, 0), counter)
        counter += 1
        addBulb(UDim2.new(1, -5, yScale, 0), counter)
    end

    -- Twinkling animation
    task.spawn(function()
        local phase = 0
        while LightsHolder.Parent do
            phase = (phase + 1) % #bulbColors
            for _, item in ipairs(bulbs) do
                if item.bulb.Parent then
                    local colorIdx = ((item.index + phase) % #bulbColors) + 1
                    local targetColor = bulbColors[colorIdx]
                    local isBright = ((item.index + phase) % 2 == 0)

                    item.bulb.BackgroundColor3 = targetColor
                    item.glow.BackgroundColor3 = targetColor
                    item.glow.BackgroundTransparency = isBright and 0.45 or 0.85
                    item.bulb.BackgroundTransparency = isBright and 0 or 0.35
                end
            end
            task.wait(0.45)
        end
    end)

    return LightsHolder
end

local function CreateBetterSnowfall(parent, guiCheck, zIndexBase)
    local SnowLayer = Create("Frame", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        ZIndex = zIndexBase or 18,
        ClipsDescendants = true
    }, parent)

    local snowSymbols = {"❄", "❅", "❆", "•"}

    task.spawn(function()
        while guiCheck.Parent and SnowLayer.Parent do
            local isDot = (math.random(1, 3) == 1)
            local flakeSize = isDot and math.random(4, 7) or math.random(10, 17)
            local startX = math.random(2, 98) / 100
            local sway = math.random(-8, 8) / 100
            local endX = math.clamp(startX + sway, 0.01, 0.99)
            local fallDuration = math.random(26, 46) / 10

            local flake
            if isDot then
                flake = Create("Frame", {
                    Size = UDim2.new(0, flakeSize, 0, flakeSize),
                    Position = UDim2.new(startX, 0, -0.04, 0),
                    BackgroundColor3 = Color3.fromRGB(245, 250, 255),
                    BackgroundTransparency = math.random(10, 35) / 100,
                    BorderSizePixel = 0,
                    ZIndex = zIndexBase or 18
                }, SnowLayer)
                Create("UICorner", {CornerRadius = UDim.new(1, 0)}, flake)

                TweenService:Create(flake, TweenInfo.new(fallDuration, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                    Position = UDim2.new(endX, 0, 1.04, 0),
                    BackgroundTransparency = 0.85
                }):Play()
            else
                flake = Create("TextLabel", {
                    Text = snowSymbols[math.random(1, 3)],
                    Size = UDim2.new(0, flakeSize, 0, flakeSize),
                    Position = UDim2.new(startX, 0, -0.05, 0),
                    BackgroundTransparency = 1,
                    TextColor3 = Color3.fromRGB(240, 248, 255),
                    TextTransparency = math.random(10, 30) / 100,
                    Font = Enum.Font.GothamBold,
                    TextSize = flakeSize,
                    ZIndex = zIndexBase or 18
                }, SnowLayer)

                TweenService:Create(flake, TweenInfo.new(fallDuration, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                    Position = UDim2.new(endX, 0, 1.05, 0),
                    Rotation = math.random(-220, 220),
                    TextTransparency = 0.85
                }):Play()
            end

            task.delay(fallDuration + 0.1, function()
                if flake and flake.Parent then
                    flake:Destroy()
                end
            end)

            task.wait(0.08)
        end
    end)

    return SnowLayer
end

local function LaunchFireworkOnly(Stage, launchX, burstY, accentColor)
    if not Stage.Parent then return end

    local Rocket = Create("Frame", {
        Size = UDim2.new(0, 5, 0, 16),
        Position = UDim2.new(launchX, -2.5, 1.02, 0),
        BackgroundColor3 = Color3.fromRGB(250, 252, 255),
        BorderSizePixel = 0,
        ZIndex = 82
    }, Stage)
    Create("UICorner", {CornerRadius = UDim.new(1, 0)}, Rocket)
    Create("UIStroke", {Color = accentColor, Thickness = 1.5}, Rocket)

    task.spawn(function()
        while Rocket.Parent and Rocket.Position.Y.Scale > burstY + 0.03 do
            local trail = Create("Frame", {
                Size = UDim2.new(0, 4, 0, 4),
                Position = UDim2.new(Rocket.Position.X.Scale, 0, Rocket.Position.Y.Scale + 0.02, 0),
                BackgroundColor3 = accentColor,
                BackgroundTransparency = 0.25,
                BorderSizePixel = 0,
                ZIndex = 81
            }, Stage)
            Create("UICorner", {CornerRadius = UDim.new(1, 0)}, trail)

            TweenService:Create(trail, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = UDim2.new(0, 1, 0, 1),
                BackgroundTransparency = 1
            }):Play()

            task.delay(0.65, function()
                if trail.Parent then trail:Destroy() end
            end)
            task.wait(0.08)
        end
    end)

    local riseTween = TweenService:Create(Rocket, TweenInfo.new(1.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = UDim2.new(launchX, -2.5, burstY, 0)
    })
    riseTween:Play()
    riseTween.Completed:Wait()

    if not Stage.Parent then return end
    if Rocket.Parent then Rocket:Destroy() end

    local sparkColors = {
        accentColor,
        Color3.fromRGB(255, 65, 65),
        Color3.fromRGB(255, 215, 80),
        Color3.fromRGB(90, 235, 160),
        Color3.fromRGB(245, 252, 255)
    }

    local sparkCount = 16
    for i = 1, sparkCount do
        local angle = ((i - 1) / sparkCount) * math.pi * 2
        local distX = math.cos(angle) * 0.13
        local distY = math.sin(angle) * 0.13
        local sColor = sparkColors[(i % #sparkColors) + 1]

        local Spark = Create("Frame", {
            Size = UDim2.new(0, 7, 0, 7),
            Position = UDim2.new(launchX, -3.5, burstY, -3.5),
            BackgroundColor3 = sColor,
            BorderSizePixel = 0,
            ZIndex = 83
        }, Stage)
        Create("UICorner", {CornerRadius = UDim.new(1, 0)}, Spark)

        TweenService:Create(Spark, TweenInfo.new(0.95, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            Position = UDim2.new(math.clamp(launchX + distX, 0.04, 0.96), -3.5, math.clamp(burstY + distY, 0.05, 0.85), -3.5),
            Size = UDim2.new(0, 2, 0, 2),
            BackgroundTransparency = 0.9
        }):Play()

        task.delay(1.0, function()
            if Spark.Parent then Spark:Destroy() end
        end)
    end
end

local function PlayChristmasFireworks(parentGui)
    if not parentGui then return end

    local Stage = Create("Frame", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        ZIndex = 80,
        ClipsDescendants = true
    }, parentGui)

    local fireworks = {
        {x = 0.20, y = 0.24, delay = 0.3, color = Color3.fromRGB(35, 195, 105)},
        {x = 0.45, y = 0.18, delay = 1.1, color = Color3.fromRGB(235, 55, 65)},
        {x = 0.68, y = 0.22, delay = 2.0, color = Color3.fromRGB(255, 215, 80)},
        {x = 0.84, y = 0.25, delay = 2.9, color = Color3.fromRGB(65, 225, 140)}
    }

    for _, fw in ipairs(fireworks) do
        task.delay(fw.delay, function()
            LaunchFireworkOnly(Stage, fw.x, fw.y, fw.color)
        end)
    end

    task.delay(6.5, function()
        if Stage.Parent then Stage:Destroy() end
    end)
end

-- =======================================================
-- THEME SELECTOR
-- =======================================================
local function OpenThemeSelector(onComplete)
    local parentGui = RunService:IsStudio() and Player.PlayerGui or (gethui and gethui() or game:GetService("CoreGui"))

    local ThemeGui = Create("ScreenGui", {ZIndexBehavior = Enum.ZIndexBehavior.Sibling, IgnoreGuiInset = true, Name = "ThemeSelectorGui"}, parentGui)

    Create("Frame", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BackgroundTransparency = 0.6,
        BorderSizePixel = 0
    }, ThemeGui)

    local MainFrame = Create("Frame", {
        Size = UDim2.new(0, 520, 0, 420),
        Position = UDim2.new(0.5, -260, 0.5, -210),
        BackgroundColor3 = Color3.fromRGB(248, 248, 252),
        BorderSizePixel = 0,
        ClipsDescendants = true
    }, ThemeGui)
    Create("UICorner", {CornerRadius = UDim.new(0, 16)}, MainFrame)
    Create("UIStroke", {Color = Color3.fromRGB(50, 50, 60), Thickness = 1.5}, MainFrame)

    MainFrame.Size = UDim2.new(0, 0, 0, 0)
    TweenService:Create(MainFrame, TweenInfo.new(0.6, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2.new(0, 520, 0, 420)}):Play()

    Create("TextLabel", {
        Text = "Choose your theme",
        Size = UDim2.new(1, 0, 0, 40),
        Position = UDim2.new(0, 0, 0, 25),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBlack,
        TextSize = 22,
        TextColor3 = Color3.fromRGB(30, 30, 38),
    }, MainFrame)

    Create("TextLabel", {
        Text = "Select a look for Virex Hub. You can change it later any time.",
        Size = UDim2.new(1, 0, 0, 20),
        Position = UDim2.new(0, 0, 0, 55),
        BackgroundTransparency = 1,
        Font = Enum.Font.Gotham,
        TextSize = 13,
        TextColor3 = Color3.fromRGB(95, 95, 108),
    }, MainFrame)

    local Themes = {
        {Name = "Crimson", Desc = "Deep dark red", Color = Color3.fromRGB(220, 20, 20), IsRainbow = false, IsChristmas = false},
        {Name = "Obsidian Violet", Desc = "Deep night purple", Color = Color3.fromRGB(150, 50, 255), IsRainbow = false, IsChristmas = false},
        {Name = "Azure", Desc = "Cold electric blue", Color = Color3.fromRGB(0, 120, 255), IsRainbow = false, IsChristmas = false},
        {Name = "Gold", Desc = "Shiny golden yellow", Color = Color3.fromRGB(255, 215, 0), IsRainbow = false, IsChristmas = false},
        {Name = "Pink", Desc = "Bright neon pink", Color = Color3.fromRGB(255, 65, 170), IsRainbow = false, IsChristmas = false},
        {Name = "Christmas", Desc = "Tree lights, snow & countdown", Color = Color3.fromRGB(35, 195, 105), IsRainbow = false, IsChristmas = true}
    }

    local Grid = Create("Frame", {
        Size = UDim2.new(1, -40, 0, 300),
        Position = UDim2.new(0, 20, 0, 90),
        BackgroundTransparency = 1
    }, MainFrame)
    Create("UIGridLayout", {CellSize = UDim2.new(0.5, -10, 0, 82), CellPadding = UDim2.new(0, 14, 0, 12), SortOrder = Enum.SortOrder.LayoutOrder}, Grid)

    local SelectedFrame = nil

    for _, themeData in ipairs(Themes) do
        local Btn = Create("TextButton", {
            BackgroundColor3 = Color3.fromRGB(235, 235, 242),
            BorderSizePixel = 0,
            Text = "",
            ClipsDescendants = true,
            AutoButtonColor = false
        }, Grid)
        Create("UICorner", {CornerRadius = UDim.new(0, 8)}, Btn)
        local stroke = Create("UIStroke", {Color = Color3.fromRGB(205, 205, 216), Thickness = 1}, Btn)

        local ColorBar = Create("Frame", {
            Size = UDim2.new(0, 8, 1, 0),
            BackgroundColor3 = themeData.Color,
            BorderSizePixel = 0
        }, Btn)
        Create("UICorner", {CornerRadius = UDim.new(0, 8)}, ColorBar)

        local DotsFrame = Create("Frame", {
            Size = UDim2.new(0, 40, 0, 15),
            Position = UDim2.new(1, -50, 0.5, -7.5),
            BackgroundTransparency = 1
        }, Btn)
        local dot1 = Create("Frame", {Size = UDim2.new(0, 8, 0, 8), Position = UDim2.new(0, 0, 0.5, -4), BackgroundColor3 = themeData.Color, BorderSizePixel = 0}, DotsFrame)
        Create("UICorner", {CornerRadius = UDim.new(1, 0)}, dot1)
        local dot2 = Create("Frame", {Size = UDim2.new(0, 8, 0, 8), Position = UDim2.new(0, 12, 0.5, -4), BackgroundColor3 = themeData.Color, BorderSizePixel = 0, BackgroundTransparency = 0.5}, DotsFrame)
        Create("UICorner", {CornerRadius = UDim.new(1, 0)}, dot2)
        local dot3 = Create("Frame", {Size = UDim2.new(0, 8, 0, 8), Position = UDim2.new(0, 24, 0.5, -4), BackgroundColor3 = themeData.Color, BorderSizePixel = 0, BackgroundTransparency = 0.8}, DotsFrame)
        Create("UICorner", {CornerRadius = UDim.new(1, 0)}, dot3)

        Create("TextLabel", {
            Text = themeData.Name,
            Size = UDim2.new(1, -60, 0, 20),
            Position = UDim2.new(0, 20, 0, 20),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            TextSize = 14,
            TextColor3 = Color3.fromRGB(35, 35, 45),
            TextXAlignment = Enum.TextXAlignment.Left
        }, Btn)

        Create("TextLabel", {
            Text = themeData.Desc,
            Size = UDim2.new(1, -60, 0, 15),
            Position = UDim2.new(0, 20, 0, 40),
            BackgroundTransparency = 1,
            Font = Enum.Font.Gotham,
            TextSize = 11,
            TextColor3 = Color3.fromRGB(95, 95, 108),
            TextXAlignment = Enum.TextXAlignment.Left
        }, Btn)

        if themeData.IsChristmas then
            Create("TextLabel", {
                Text = "🎄",
                Size = UDim2.new(0, 30, 0, 30),
                Position = UDim2.new(1, -40, 0, 10),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamBold,
                TextSize = 20
            }, Btn)
        end

        if themeData.IsRainbow then
            task.spawn(function()
                local hue = 0
                while Btn.Parent do
                    hue = (hue + 0.02) % 1
                    local rainbowColor = Color3.fromHSV(hue, 1, 1)
                    ColorBar.BackgroundColor3 = rainbowColor
                    dot1.BackgroundColor3 = rainbowColor
                    dot2.BackgroundColor3 = rainbowColor
                    dot3.BackgroundColor3 = rainbowColor
                    task.wait(0.05)
                end
            end)
        end

        Btn.MouseEnter:Connect(function()
            TweenService:Create(stroke, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {Color = Color3.fromRGB(100, 100, 100)}):Play()
            TweenService:Create(Btn, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {BackgroundColor3 = Color3.fromRGB(35, 35, 40)}):Play()
        end)

        Btn.MouseLeave:Connect(function()
            if SelectedFrame ~= Btn then
                TweenService:Create(stroke, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {Color = Color3.fromRGB(40, 40, 45)}):Play()
                TweenService:Create(Btn, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {BackgroundColor3 = Color3.fromRGB(25, 25, 30)}):Play()
            end
        end)

        Btn.MouseButton1Click:Connect(function()
            if SelectedFrame then
                local oldStroke = SelectedFrame:FindFirstChildOfClass("UIStroke")
                if oldStroke then oldStroke.Color = Color3.fromRGB(40, 40, 45) end
            end
            SelectedFrame = Btn
            stroke.Color = themeData.Color

            SelectedThemeColor = themeData.Color
            SelectedThemeName = themeData.Name
            IsRainbow = themeData.IsRainbow or false
            IsChristmas = themeData.IsChristmas or false

            local originalColor = Btn.BackgroundColor3
            TweenService:Create(Btn, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {BackgroundColor3 = themeData.Color}):Play()
            task.wait(0.3)
            TweenService:Create(Btn, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {BackgroundColor3 = originalColor}):Play()

            task.wait(0.4)
            TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 0)}):Play()
            task.wait(0.3)
            ThemeGui:Destroy()
            onComplete()
        end)
    end
end

-- =======================================================
-- VIREX HUB - LOADER MENU
-- =======================================================
local function OpenVirexHubLoader()
    local parentGui = RunService:IsStudio() and Player.PlayerGui or
       (gethui and gethui() or game:GetService("CoreGui"))

    local LoaderGui = Create("ScreenGui", {
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        IgnoreGuiInset = true,
        Name = "VirexHubLoaderGui"
    }, parentGui)

    local currentAccent = SelectedThemeColor
    local dynamicColorObjects = {}

    local function registerAccent(obj, prop)
        table.insert(dynamicColorObjects, {obj = obj, prop = prop})
        obj[prop] = currentAccent
    end

    if IsRainbow then
        task.spawn(function()
            local h = 0
            while LoaderGui.Parent do
                h = (h + 0.02) % 1
                currentAccent = Color3.fromHSV(h, 1, 1)
                for _, item in ipairs(dynamicColorObjects) do
                    if item.obj and item.obj.Parent then
                        item.obj[item.prop] = currentAccent
                    end
                end
                task.wait(0.05)
            end
        end)
    end

    local LoaderFrameSize = UDim2.new(0, 800, 0, 495)
    local LoaderFrame = Create("Frame", {
        Size = LoaderFrameSize,
        Position = UDim2.new(0.5, -400, 0.5, -247.5),
        BackgroundColor3 = Color3.fromRGB(14, 11, 12),
        BorderSizePixel = 0,
        Visible = true,
        Active = true,
        ClipsDescendants = true,
        Name = "LoaderFrame"
    }, LoaderGui)
    Create("UICorner", {CornerRadius = UDim.new(0, 14)}, LoaderFrame)
    local mainFrameStroke = Create("UIStroke", {Color = currentAccent, Thickness = 2}, LoaderFrame)
    registerAccent(mainFrameStroke, "Color")

    if IsChristmas then
        CreateChristmasLightsBorder(LoaderFrame, 35)
        CreateBetterSnowfall(LoaderFrame, LoaderGui, 31)

        task.delay(1.8, function()
            if LoaderGui.Parent then
                PlayChristmasFireworks(LoaderGui)
            end
        end)
    end

    -- TOP HEADER
    local Header = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 48),
        BackgroundColor3 = Color3.fromRGB(20, 14, 16),
        BorderSizePixel = 0,
        ZIndex = 5
    }, LoaderFrame)
    Create("UICorner", {CornerRadius = UDim.new(0, 14)}, Header)

    local headerLine = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 1.5),
        Position = UDim2.new(0, 0, 1, -1.5),
        BackgroundColor3 = currentAccent,
        BorderSizePixel = 0,
        ZIndex = 6
    }, Header)
    registerAccent(headerLine, "BackgroundColor3")

    local HeaderBadge = Create("Frame", {
        Size = UDim2.new(0, 28, 0, 28),
        Position = UDim2.new(0, 14, 0.5, -14),
        BackgroundColor3 = Color3.fromRGB(32, 20, 24),
        BorderSizePixel = 0,
        ZIndex = 6
    }, Header)
    Create("UICorner", {CornerRadius = UDim.new(0, 7)}, HeaderBadge)
    local badgeStroke = Create("UIStroke", {Color = currentAccent, Thickness = 1.2}, HeaderBadge)
    registerAccent(badgeStroke, "Color")

    local badgeIcon = Create("TextLabel", {
        Text = "VH",
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBlack,
        TextSize = 11,
        TextColor3 = currentAccent,
        ZIndex = 7
    }, HeaderBadge)
    registerAccent(badgeIcon, "TextColor3")

    Create("TextLabel", {
        Text = "VIREX HUB",
        Size = UDim2.new(0, 140, 0, 18),
        Position = UDim2.new(0, 50, 0, 8),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBlack,
        TextSize = 14,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 6
    }, Header)

    Create("TextLabel", {
        Text = "Theme: " .. tostring(SelectedThemeName) .. "  |  Place ID: " .. tostring(game.PlaceId),
        Size = UDim2.new(0, 320, 0, 14),
        Position = UDim2.new(0, 50, 0, 26),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamMedium,
        TextSize = 11,
        TextColor3 = Color3.fromRGB(165, 155, 160),
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 6
    }, Header)

    -- FIVE-HOUR KEY SESSION COUNTDOWN (shown directly in the loader)
    local LoaderSessionPill = Create("Frame", {
        Size = UDim2.new(0, 190, 0, 28),
        Position = UDim2.new(1, -520, 0.5, -14),
        BackgroundColor3 = Color3.fromRGB(28, 20, 24),
        BorderSizePixel = 0,
        ZIndex = 6
    }, Header)
    Create("UICorner", {CornerRadius = UDim.new(0, 7)}, LoaderSessionPill)
    local LoaderSessionStroke = Create("UIStroke", {Color = currentAccent, Thickness = 1.1}, LoaderSessionPill)
    registerAccent(LoaderSessionStroke, "Color")
    local LoaderSessionText = Create("TextLabel", {
        Text = "KEY: 05:00:00",
        Size = UDim2.new(1, -12, 1, 0),
        Position = UDim2.new(0, 6, 0, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextXAlignment = Enum.TextXAlignment.Center,
        ZIndex = 7
    }, LoaderSessionPill)
    task.spawn(function()
        while LoaderGui.Parent and LoaderSessionText.Parent do
            local remaining = math.max(0, (ActiveKeySessionExpires or (os.time() + KEY_CACHE_DURATION)) - os.time())
            local hours = math.floor(remaining / 3600)
            local minutes = math.floor((remaining % 3600) / 60)
            local seconds = remaining % 60
            LoaderSessionText.Text = string.format("KEY: %02d:%02d:%02d", hours, minutes, seconds)
            if remaining <= 0 then
                LoaderSessionText.Text = "KEY: EXPIRED"
                break
            end
            task.wait(1)
        end
    end)

    if IsChristmas then
        local LoaderXmasPill = Create("Frame", {
            Size = UDim2.new(0, 235, 0, 28),
            Position = UDim2.new(1, -320, 0.5, -14),
            BackgroundColor3 = Color3.fromRGB(20, 42, 28),
            BorderSizePixel = 0,
            ZIndex = 6
        }, Header)
        Create("UICorner", {CornerRadius = UDim.new(0, 7)}, LoaderXmasPill)
        Create("UIStroke", {Color = Color3.fromRGB(45, 205, 115), Thickness = 1.2}, LoaderXmasPill)

        local LoaderXmasText = Create("TextLabel", {
            Text = GetChristmasCountdownText(),
            Size = UDim2.new(1, -12, 1, 0),
            Position = UDim2.new(0, 6, 0, 0),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            TextSize = 11,
            TextColor3 = Color3.fromRGB(145, 255, 185),
            ZIndex = 7
        }, LoaderXmasPill)

        task.spawn(function()
            while LoaderGui.Parent do
                LoaderXmasText.Text = GetChristmasCountdownText()
                task.wait(1)
            end
        end)
    end

    local LoaderMinBtn = Create("TextButton", {
        Text = "-",
        Font = Enum.Font.GothamBlack,
        TextSize = 18,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundColor3 = Color3.fromRGB(28, 20, 24),
        Size = UDim2.new(0, 28, 0, 28),
        Position = UDim2.new(1, -76, 0.5, -14),
        BorderSizePixel = 0,
        ZIndex = 6
    }, Header)
    Create("UICorner", {CornerRadius = UDim.new(0, 7)}, LoaderMinBtn)
    local minBtnStroke = Create("UIStroke", {Color = currentAccent, Thickness = 1}, LoaderMinBtn)
    registerAccent(minBtnStroke, "Color")

    local LoaderCloseBtn = Create("TextButton", {
        Text = "X",
        Font = Enum.Font.GothamBlack,
        TextSize = 13,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundColor3 = Color3.fromRGB(28, 20, 24),
        Size = UDim2.new(0, 28, 0, 28),
        Position = UDim2.new(1, -42, 0.5, -14),
        BorderSizePixel = 0,
        ZIndex = 6
    }, Header)
    Create("UICorner", {CornerRadius = UDim.new(0, 7)}, LoaderCloseBtn)
    local closeBtnStroke = Create("UIStroke", {Color = currentAccent, Thickness = 1}, LoaderCloseBtn)
    registerAccent(closeBtnStroke, "Color")

    -- MINIMIZED FLOATING BUTTON (ID: 87864407653342)
    local LoaderMinimized = Create("ImageButton", {
        Image = MinimizedImageId,
        BackgroundColor3 = currentAccent,
        Size = UDim2.new(0, 72, 0, 72),
        Position = UDim2.new(0, 50, 0, 50),
        BorderSizePixel = 0,
        Visible = false,
        Active = true,
        ScaleType = Enum.ScaleType.Crop,
        ZIndex = 50
    }, LoaderGui)
    Create("UICorner", {CornerRadius = UDim.new(1, 0)}, LoaderMinimized)
    local loaderMinStroke = Create("UIStroke", {Color = currentAccent, Thickness = 2}, LoaderMinimized)
    registerAccent(LoaderMinimized, "BackgroundColor3")
    registerAccent(loaderMinStroke, "Color")

    -- DRAG LOGIC
    local dragging, dragInput, dragStart, startPos
    Header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = LoaderFrame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    Header.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            LoaderFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)

    local lmDragging, lmDragInput, lmDragStart, lmStartPos, lmMoved
    LoaderMinimized.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            lmDragging = true; lmMoved = false; lmDragStart = input.Position; lmStartPos = LoaderMinimized.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then lmDragging = false end
            end)
        end
    end)
    LoaderMinimized.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            lmDragInput = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == lmDragInput and lmDragging then
            local delta = input.Position - lmDragStart
            if delta.Magnitude > 4 then lmMoved = true end
            LoaderMinimized.Position = UDim2.new(lmStartPos.X.Scale, lmStartPos.X.Offset + delta.X, lmStartPos.Y.Scale, lmStartPos.Y.Offset + delta.Y)
        end
    end)

    LoaderMinBtn.MouseButton1Click:Connect(function()
        LoaderFrame.Visible = false
        LoaderMinimized.Visible = true
        LoaderMinimized.Size = UDim2.new(0, 0, 0, 0)
        TweenService:Create(LoaderMinimized, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, 72, 0, 72)}):Play()
    end)

    LoaderMinimized.MouseButton1Click:Connect(function()
        if lmMoved then return end
        TweenService:Create(LoaderMinimized, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {Size = UDim2.new(0, 0, 0, 0)}):Play()
        task.wait(0.25)
        LoaderMinimized.Visible = false
        LoaderFrame.Visible = true
    end)

    LoaderCloseBtn.MouseButton1Click:Connect(function()
        LoaderGui:Destroy()
    end)

    -- LEFT PANEL
    local LeftSection = Create("Frame", {
        Size = UDim2.new(0, 495, 1, -64),
        Position = UDim2.new(0, 14, 0, 56),
        BackgroundColor3 = Color3.fromRGB(19, 14, 16),
        BorderSizePixel = 0,
        ZIndex = 4
    }, LoaderFrame)
    Create("UICorner", {CornerRadius = UDim.new(0, 10)}, LeftSection)
    Create("UIStroke", {Color = Color3.fromRGB(45, 34, 38), Thickness = 1}, LeftSection)

    local scripts = SupportedGamesList
    local totalSupportedGames = #scripts
    local favorites = {}

    local function executeScriptUrl(url)
        local shrink = TweenService:Create(LoaderFrame, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
            Size = UDim2.new(0, 0, 0, 0),
            Position = UDim2.new(0.5, 0, 0.5, 0)
        })
        shrink:Play()
        shrink.Completed:Connect(function()
            LoaderGui:Destroy()
            pcall(function()
                loadstring(game:HttpGet(url))()
            end)
        end)
    end

    -- AUTO-DETECTED CURRENT GAME BANNER
    local matchedScript = nil
    for _, sData in ipairs(scripts) do
        if sData.PlaceId and tonumber(sData.PlaceId) > 0 and tonumber(sData.PlaceId) == tonumber(game.PlaceId) then
            matchedScript = sData
            break
        end
    end

    local DetectedBanner = Create("Frame", {
        Size = UDim2.new(1, -20, 0, 68),
        Position = UDim2.new(0, 10, 0, 10),
        BackgroundColor3 = Color3.fromRGB(27, 19, 22),
        BorderSizePixel = 0,
        ZIndex = 5
    }, LeftSection)
    Create("UICorner", {CornerRadius = UDim.new(0, 8)}, DetectedBanner)
    local bannerStroke = Create("UIStroke", {Color = currentAccent, Thickness = 1.2}, DetectedBanner)
    registerAccent(bannerStroke, "Color")

    local DetectedIcon = Create("ImageLabel", {
        Size = UDim2.new(0, 46, 0, 46),
        Position = UDim2.new(0, 10, 0.5, -23),
        BackgroundColor3 = Color3.fromRGB(38, 28, 32),
        Image = matchedScript and GetGameIconUrl(matchedScript.PlaceId) or GetGameIconUrl(game.PlaceId),
        BorderSizePixel = 0,
        ZIndex = 6
    }, DetectedBanner)
    Create("UICorner", {CornerRadius = UDim.new(0, 8)}, DetectedIcon)

    if matchedScript then
        Create("TextLabel", {
            Text = matchedScript.Name,
            Size = UDim2.new(1, -175, 0, 22),
            Position = UDim2.new(0, 66, 0, 12),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            TextSize = 14,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 6
        }, DetectedBanner)

        local detectedSub = Create("TextLabel", {
            Text = "Auto-matched script ready to run",
            Size = UDim2.new(1, -175, 0, 18),
            Position = UDim2.new(0, 66, 0, 34),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamMedium,
            TextSize = 11,
            TextColor3 = currentAccent,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 6
        }, DetectedBanner)
        registerAccent(detectedSub, "TextColor3")

        local ExecNowBtn = Create("TextButton", {
            Text = "EXECUTE",
            Size = UDim2.new(0, 96, 0, 36),
            Position = UDim2.new(1, -108, 0.5, -18),
            BackgroundColor3 = currentAccent,
            Font = Enum.Font.GothamBlack,
            TextSize = 12,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            BorderSizePixel = 0,
            ZIndex = 6
        }, DetectedBanner)
        Create("UICorner", {CornerRadius = UDim.new(0, 7)}, ExecNowBtn)
        registerAccent(ExecNowBtn, "BackgroundColor3")

        ExecNowBtn.MouseButton1Click:Connect(function()
            executeScriptUrl(matchedScript.URL)
        end)
    else
        Create("TextLabel", {
            Text = "This game is not found in the script",
            Size = UDim2.new(1, -80, 0, 22),
            Position = UDim2.new(0, 66, 0, 13),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            TextSize = 13,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 6
        }, DetectedBanner)

        Create("TextLabel", {
            Text = "Pick a supported game below or search scripts",
            Size = UDim2.new(1, -80, 0, 18),
            Position = UDim2.new(0, 66, 0, 35),
            BackgroundTransparency = 1,
            Font = Enum.Font.Gotham,
            TextSize = 11,
            TextColor3 = Color3.fromRGB(165, 155, 160),
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 6
        }, DetectedBanner)
    end

    -- SEARCH BAR + DYNAMIC SUPPORTED GAMES COUNTER
    local SearchRow = Create("Frame", {
        Size = UDim2.new(1, -20, 0, 36),
        Position = UDim2.new(0, 10, 0, 86),
        BackgroundTransparency = 1,
        ZIndex = 5
    }, LeftSection)

    local SearchBoxFrame = Create("Frame", {
        Size = UDim2.new(1, -152, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundColor3 = Color3.fromRGB(25, 19, 22),
        BorderSizePixel = 0,
        ZIndex = 5
    }, SearchRow)
    Create("UICorner", {CornerRadius = UDim.new(0, 8)}, SearchBoxFrame)
    Create("UIStroke", {Color = Color3.fromRGB(50, 38, 44), Thickness = 1}, SearchBoxFrame)

    local SearchBox = Create("TextBox", {
        Size = UDim2.new(1, -18, 1, 0),
        Position = UDim2.new(0, 10, 0, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        PlaceholderText = "Search scripts",
        PlaceholderColor3 = Color3.fromRGB(130, 120, 125),
        TextXAlignment = Enum.TextXAlignment.Left,
        ClearTextOnFocus = false,
        ZIndex = 6
    }, SearchBoxFrame)

    local CountPill = Create("Frame", {
        Size = UDim2.new(0, 144, 1, 0),
        Position = UDim2.new(1, -144, 0, 0),
        BackgroundColor3 = Color3.fromRGB(27, 19, 22),
        BorderSizePixel = 0,
        ZIndex = 5
    }, SearchRow)
    Create("UICorner", {CornerRadius = UDim.new(0, 8)}, CountPill)
    local countStroke = Create("UIStroke", {Color = currentAccent, Thickness = 1}, CountPill)
    registerAccent(countStroke, "Color")

    local CountLabel = Create("TextLabel", {
        Text = tostring(totalSupportedGames) .. " supported games",
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextColor3 = currentAccent,
        ZIndex = 6
    }, CountPill)
    registerAccent(CountLabel, "TextColor3")

    -- SCROLLABLE SCRIPT LIST
    local ScrollContainer = Create("ScrollingFrame", {
        Size = UDim2.new(1, -20, 1, -138),
        Position = UDim2.new(0, 10, 0, 130),
        BackgroundTransparency = 1,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = currentAccent,
        BorderSizePixel = 0,
        ZIndex = 5
    }, LeftSection)
    registerAccent(ScrollContainer, "ScrollBarImageColor3")

    Create("UIListLayout", {
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        Padding = UDim.new(0, 7),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, ScrollContainer)
    Create("UIPadding", {PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 4)}, ScrollContainer)

    local allRows = {}
    local refreshListOrder

    local function CreateScriptRow(sData, index)
        local row = Create("Frame", {
            Size = UDim2.new(1, -6, 0, 52),
            BackgroundColor3 = Color3.fromRGB(25, 19, 22),
            BorderSizePixel = 0,
            LayoutOrder = index * 10,
            ZIndex = 6
        }, ScrollContainer)
        Create("UICorner", {CornerRadius = UDim.new(0, 8)}, row)
        Create("UIStroke", {Color = Color3.fromRGB(45, 34, 38), Thickness = 1}, row)

        local gameImgId = GetGameIconUrl(sData.PlaceId)
        local GameThumb = Create("ImageLabel", {
            Size = UDim2.new(0, 38, 0, 38),
            Position = UDim2.new(0, 8, 0.5, -19),
            BackgroundColor3 = Color3.fromRGB(36, 26, 30),
            Image = gameImgId,
            BorderSizePixel = 0,
            ZIndex = 7
        }, row)
        Create("UICorner", {CornerRadius = UDim.new(0, 7)}, GameThumb)

        if gameImgId == "" then
            Create("TextLabel", {
                Text = string.sub(sData.Name, 1, 1),
                Size = UDim2.new(1, 0, 1, 0),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamBlack,
                TextSize = 15,
                TextColor3 = Color3.fromRGB(220, 210, 215),
                ZIndex = 8
            }, GameThumb)
        end

        Create("TextLabel", {
            Text = sData.Name,
            Size = UDim2.new(1, -155, 0, 18),
            Position = UDim2.new(0, 54, 0, 8),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            TextSize = 13,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 7
        }, row)

        local placeStr = (sData.PlaceId and tonumber(sData.PlaceId) > 0) and tostring(sData.PlaceId) or "Universal"
        local subInfo = (sData.PlaceId and tonumber(sData.PlaceId) > 0) and ("Place ID: " .. placeStr) or "Universal / Multi-Place"
        Create("TextLabel", {
            Text = subInfo,
            Size = UDim2.new(1, -155, 0, 15),
            Position = UDim2.new(0, 54, 0, 27),
            BackgroundTransparency = 1,
            Font = Enum.Font.Gotham,
            TextSize = 11,
            TextColor3 = Color3.fromRGB(155, 145, 150),
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 7
        }, row)

        local favBtn = Create("TextButton", {
            Text = "☆",
            Size = UDim2.new(0, 28, 0, 28),
            Position = UDim2.new(1, -112, 0.5, -14),
            BackgroundColor3 = Color3.fromRGB(32, 22, 26),
            Font = Enum.Font.GothamBold,
            TextSize = 14,
            TextColor3 = Color3.fromRGB(170, 160, 165),
            BorderSizePixel = 0,
            ZIndex = 7
        }, row)
        Create("UICorner", {CornerRadius = UDim.new(0, 7)}, favBtn)

        local copyUrlBtn = Create("TextButton", {
            Text = "URL",
            Size = UDim2.new(0, 34, 0, 28),
            Position = UDim2.new(1, -78, 0.5, -14),
            BackgroundColor3 = Color3.fromRGB(32, 22, 26),
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            TextColor3 = Color3.fromRGB(210, 200, 205),
            BorderSizePixel = 0,
            ZIndex = 7
        }, row)
        Create("UICorner", {CornerRadius = UDim.new(0, 7)}, copyUrlBtn)

        copyUrlBtn.MouseButton1Click:Connect(function()
            if setclipboard then
                setclipboard('loadstring(game:HttpGet("' .. sData.URL .. '"))()')
                ShowNotification(sData.Name .. " loadstring copied!")
            end
        end)

        local runBtn = Create("TextButton", {
            Text = "▶",
            Size = UDim2.new(0, 32, 0, 28),
            Position = UDim2.new(1, -38, 0.5, -14),
            BackgroundColor3 = Color3.fromRGB(34, 24, 28),
            Font = Enum.Font.GothamBold,
            TextSize = 12,
            TextColor3 = currentAccent,
            BorderSizePixel = 0,
            ZIndex = 7
        }, row)
        Create("UICorner", {CornerRadius = UDim.new(0, 7)}, runBtn)
        local rStroke = Create("UIStroke", {Color = currentAccent, Thickness = 1}, runBtn)
        registerAccent(rStroke, "Color")
        registerAccent(runBtn, "TextColor3")

        runBtn.MouseButton1Click:Connect(function()
            executeScriptUrl(sData.URL)
        end)

        local itemEntry = {
            Row = row,
            Name = sData.Name,
            PlaceIdStr = string.lower(placeStr),
            BaseIndex = index,
            FavBtn = favBtn
        }

        favBtn.MouseButton1Click:Connect(function()
            favorites[sData.Name] = not favorites[sData.Name]
            if favorites[sData.Name] then
                favBtn.Text = "★"
                favBtn.TextColor3 = currentAccent
                ShowNotification("Pinned " .. sData.Name .. " to top")
            else
                favBtn.Text = "☆"
                favBtn.TextColor3 = Color3.fromRGB(170, 160, 165)
                ShowNotification("Unpinned " .. sData.Name)
            end
            refreshListOrder()
        end)

        return itemEntry
    end

    local listLayout = ScrollContainer:FindFirstChildOfClass("UIListLayout")

    refreshListOrder = function()
        local query = string.lower(SearchBox.Text)
        local visibleCount = 0
        for _, item in ipairs(allRows) do
            local isFav = favorites[item.Name] == true
            item.Row.LayoutOrder = (isFav and 0 or 100) + item.BaseIndex
            if isFav then
                item.FavBtn.TextColor3 = currentAccent
            end
            local matches = (query == "" or string.find(string.lower(item.Name), query, 1, true) ~= nil or string.find(item.PlaceIdStr, query, 1, true) ~= nil)
            item.Row.Visible = matches
            if matches then
                visibleCount += 1
            end
        end
        if query == "" then
            CountLabel.Text = tostring(totalSupportedGames) .. " supported games"
        else
            CountLabel.Text = tostring(visibleCount) .. " / " .. tostring(totalSupportedGames) .. " found"
        end
        ScrollContainer.CanvasSize = UDim2.new(0, 0, 0, listLayout.AbsoluteContentSize.Y + 10)
    end

    for idx, sData in ipairs(scripts) do
        table.insert(allRows, CreateScriptRow(sData, idx))
    end
    refreshListOrder()

    SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
        refreshListOrder()
    end)

    -- RIGHT PANEL: SERVER DETAILS + LIVE CLOCK + COPY ALL & SERVER HOP
    local RightSection = Create("Frame", {
        Size = UDim2.new(0, 266, 1, -64),
        Position = UDim2.new(0, 520, 0, 56),
        BackgroundColor3 = Color3.fromRGB(19, 14, 16),
        BorderSizePixel = 0,
        ZIndex = 4
    }, LoaderFrame)
    Create("UICorner", {CornerRadius = UDim.new(0, 10)}, RightSection)
    Create("UIStroke", {Color = Color3.fromRGB(45, 34, 38), Thickness = 1}, RightSection)

    local GamePreview = Create("ImageLabel", {
        Size = UDim2.new(1, -20, 0, 96),
        Position = UDim2.new(0, 10, 0, 10),
        BackgroundColor3 = Color3.fromRGB(28, 20, 24),
        Image = GetGameIconUrl(game.PlaceId),
        ScaleType = Enum.ScaleType.Crop,
        BorderSizePixel = 0,
        ZIndex = 5
    }, RightSection)
    Create("UICorner", {CornerRadius = UDim.new(0, 8)}, GamePreview)

    local CurrentGameBadge = Create("Frame", {
        Size = UDim2.new(0, 92, 0, 18),
        Position = UDim2.new(0, 8, 1, -24),
        BackgroundColor3 = Color3.fromRGB(14, 11, 12),
        BackgroundTransparency = 0.2,
        BorderSizePixel = 0,
        ZIndex = 6
    }, GamePreview)
    Create("UICorner", {CornerRadius = UDim.new(0, 5)}, CurrentGameBadge)

    Create("TextLabel", {
        Text = "CURRENT GAME",
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBlack,
        TextSize = 8,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        ZIndex = 7
    }, CurrentGameBadge)

    local GameTitleLabel = Create("TextLabel", {
        Text = "Loading Game...",
        Size = UDim2.new(1, -20, 0, 18),
        Position = UDim2.new(0, 10, 0, 110),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = 5
    }, RightSection)

    Create("TextLabel", {
        Text = "Server details & quick actions",
        Size = UDim2.new(1, -20, 0, 14),
        Position = UDim2.new(0, 10, 0, 127),
        BackgroundTransparency = 1,
        Font = Enum.Font.Gotham,
        TextSize = 10,
        TextColor3 = Color3.fromRGB(155, 145, 150),
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 5
    }, RightSection)

    task.spawn(function()
        local ok, info = pcall(function()
            return MarketplaceService:GetProductInfo(game.PlaceId)
        end)
        if ok and info and info.Name then
            GameTitleLabel.Text = info.Name
        else
            GameTitleLabel.Text = "Place #" .. tostring(game.PlaceId)
        end
    end)

    local function CreateDetailCard(yPos, titleText, valueText, showCopyBtn)
        local card = Create("Frame", {
            Size = UDim2.new(1, -20, 0, 42),
            Position = UDim2.new(0, 10, 0, yPos),
            BackgroundColor3 = Color3.fromRGB(25, 19, 22),
            BorderSizePixel = 0,
            ZIndex = 5
        }, RightSection)
        Create("UICorner", {CornerRadius = UDim.new(0, 8)}, card)
        Create("UIStroke", {Color = Color3.fromRGB(45, 34, 38), Thickness = 1}, card)

        local rightPad = (showCopyBtn == false) and 16 or 48

        Create("TextLabel", {
            Text = titleText,
            Size = UDim2.new(1, -rightPad, 0, 13),
            Position = UDim2.new(0, 10, 0, 5),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            TextSize = 9,
            TextColor3 = Color3.fromRGB(155, 145, 150),
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 6
        }, card)

        local valLabel = Create("TextLabel", {
            Text = tostring(valueText),
            Size = UDim2.new(1, -rightPad, 0, 17),
            Position = UDim2.new(0, 10, 0, 19),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            TextSize = 11,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 6
        }, card)

        if showCopyBtn ~= false then
            local copyBtn = Create("TextButton", {
                Text = "Copy",
                Size = UDim2.new(0, 36, 0, 22),
                Position = UDim2.new(1, -44, 0.5, -11),
                BackgroundColor3 = Color3.fromRGB(34, 24, 28),
                Font = Enum.Font.GothamBold,
                TextSize = 10,
                TextColor3 = currentAccent,
                BorderSizePixel = 0,
                ZIndex = 6
            }, card)
            Create("UICorner", {CornerRadius = UDim.new(0, 6)}, copyBtn)
            registerAccent(copyBtn, "TextColor3")

            copyBtn.MouseButton1Click:Connect(function()
                if setclipboard then
                    setclipboard(tostring(valLabel.Text))
                    ShowNotification(titleText .. " copied!")
                end
            end)
        end

        return valLabel
    end

    local jobIdStr = (game.JobId and game.JobId ~= "") and tostring(game.JobId) or "Studio / Local"
    local executorStr = GetExecutorName()

    CreateDetailCard(147, "PLACE ID", tostring(game.PlaceId), true)
    CreateDetailCard(194, "JOB ID", jobIdStr, true)
    CreateDetailCard(241, "EXECUTOR", executorStr, true)
    local liveClockLabel = CreateDetailCard(288, "CURRENT TIME", os.date("%H:%M:%S"), false)

    task.spawn(function()
        while LoaderGui.Parent do
            local now = os.date("*t")
            liveClockLabel.Text = string.format("%02d:%02d:%02d", now.hour, now.min, now.sec)
            task.wait(1)
        end
    end)

    local CopyAllBtn = Create("TextButton", {
        Text = "Copy all game info",
        Size = UDim2.new(0.58, -13, 0, 36),
        Position = UDim2.new(0, 10, 1, -46),
        BackgroundColor3 = currentAccent,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
        ZIndex = 6
    }, RightSection)
    Create("UICorner", {CornerRadius = UDim.new(0, 8)}, CopyAllBtn)
    registerAccent(CopyAllBtn, "BackgroundColor3")

    local HopBtn = Create("TextButton", {
        Text = "Server Hop",
        Size = UDim2.new(0.42, -12, 0, 36),
        Position = UDim2.new(0.58, 2, 1, -46),
        BackgroundColor3 = Color3.fromRGB(28, 20, 24),
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextColor3 = currentAccent,
        BorderSizePixel = 0,
        ZIndex = 6
    }, RightSection)
    Create("UICorner", {CornerRadius = UDim.new(0, 8)}, HopBtn)
    local hopStroke = Create("UIStroke", {Color = currentAccent, Thickness = 1.2}, HopBtn)
    registerAccent(hopStroke, "Color")
    registerAccent(HopBtn, "TextColor3")

    CopyAllBtn.MouseButton1Click:Connect(function()
        if setclipboard then
            local allInfo = string.format(
                "Game: %s\nPlace ID: %s\nJob ID: %s\nExecutor: %s\nTime: %s",
                GameTitleLabel.Text,
                tostring(game.PlaceId),
                jobIdStr,
                executorStr,
                liveClockLabel.Text
            )
            setclipboard(allInfo)
            ShowNotification("All game info copied!")
        end
    end)

    HopBtn.MouseButton1Click:Connect(function()
        ShowNotification("Finding a new server...")
        pcall(function()
            local url = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100", game.PlaceId)
            local raw = game:HttpGet(url)
            local decoded = HttpService:JSONDecode(raw)
            if decoded and decoded.data then
                for _, srv in ipairs(decoded.data) do
                    if srv.id ~= game.JobId and tonumber(srv.playing) < tonumber(srv.maxPlayers) then
                        TeleportService:TeleportToPlaceInstance(game.PlaceId, srv.id, Player)
                        return
                    end
                end
            end
            TeleportService:Teleport(game.PlaceId, Player)
        end)
    end)

    local openTween = TweenService:Create(LoaderFrame, TweenInfo.new(0.65, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        Size = LoaderFrameSize
    })
    openTween:Play()
    openTween.Completed:Connect(function()
        if SearchBox and SearchBox.Parent then
            pcall(function()
                SearchBox:CaptureFocus()
            end)
        end
    end)
end

-- =======================================================
-- KRYVEX KEY SYSTEM
-- =======================================================
function KeySystem:CreateKeySystem(Config)
    local Keys = Config.Keys or {"", "", ""}
    local MainScriptCallback = Config.MainScriptCallback or function(success) end
    local DiscordLink = "https://discord.gg/prVF5TY5W"

    local ExistingCachedSession = GetCachedKeyData(Keys)

    local ThemeColor = SelectedThemeColor
    local WhiteColor = Color3.fromRGB(255, 255, 255)
    local DarkBg = Color3.fromRGB(13, 12, 15)
    local PanelBg = Color3.fromRGB(19, 17, 22)
    local CardBg = Color3.fromRGB(25, 22, 29)
    local ExecutorName = GetExecutorName()
    local PlatformName = GetPlatformName()

    -- Check if current game is supported
    local IsCurrentGameSupported = false
    for _, gData in ipairs(SupportedGamesList) do
        if gData.PlaceId and tonumber(gData.PlaceId) > 0 and tonumber(gData.PlaceId) == tonumber(game.PlaceId) then
            IsCurrentGameSupported = true
            break
        end
    end

    local DynamicAccentObjs = {}
    local function RegisterKeyAccent(obj, prop)
        table.insert(DynamicAccentObjs, {obj = obj, prop = prop})
        obj[prop] = ThemeColor
    end

    local KContainerSize = UDim2.new(0, 790, 0, 505)

    local KeySystemGui = Create("ScreenGui", {
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling, IgnoreGuiInset = true, Name = "KeySystemGui"
    }, RunService:IsStudio() and Player.PlayerGui or (gethui and gethui() or game:GetService("CoreGui")))

    if IsRainbow then
        task.spawn(function()
            local h = 0
            while KeySystemGui.Parent do
                h = (h + 0.02) % 1
                local c = Color3.fromHSV(h, 1, 1)
                for _, entry in ipairs(DynamicAccentObjs) do
                    if entry.obj and entry.obj.Parent then
                        entry.obj[entry.prop] = c
                    end
                end
                task.wait(0.05)
            end
        end)
    end

    local KeyContainer = Create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = DarkBg,
        BorderSizePixel = 0,
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = KContainerSize,
        Active = true,
        Name = "KeyContainer",
        ClipsDescendants = true
    }, KeySystemGui)
    Create("UICorner", {CornerRadius = UDim.new(0, 14)}, KeyContainer)
    local MainStroke = Create("UIStroke", {Color = ThemeColor, Thickness = 1.8}, KeyContainer)
    RegisterKeyAccent(MainStroke, "Color")

    -- CHRISTMAS TREE LIGHTS AROUND RECTANGLE, BETTER SNOWFALL & FIREWORKS (NO SANTA)
    if IsChristmas then
        CreateChristmasLightsBorder(KeyContainer, 35)
        CreateBetterSnowfall(KeyContainer, KeySystemGui, 18)

        task.delay(1.8, function()
            if KeySystemGui.Parent then
                PlayChristmasFireworks(KeySystemGui)
            end
        end)
    else
        -- AMBIENT PARTICLES FOR OTHER THEMES
        local ParticleLayer = Create("Frame", {
            Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ZIndex = 1, ClipsDescendants = true
        }, KeyContainer)

        task.spawn(function()
            while KeySystemGui.Parent do
                local dotSize = math.random(3, 6)
                local dot = Create("Frame", {
                    Size = UDim2.new(0, dotSize, 0, dotSize),
                    Position = UDim2.new(math.random(5, 95) / 100, 0, 1.02, 0),
                    BackgroundColor3 = ThemeColor,
                    BackgroundTransparency = 0.65,
                    BorderSizePixel = 0,
                    ZIndex = 1
                }, ParticleLayer)
                Create("UICorner", {CornerRadius = UDim.new(1, 0)}, dot)

                local riseTime = math.random(5, 8)
                TweenService:Create(dot, TweenInfo.new(riseTime, Enum.EasingStyle.Linear), {
                    Position = UDim2.new(dot.Position.X.Scale, 0, -0.05, 0),
                    BackgroundTransparency = 1
                }):Play()

                task.delay(riseTime + 0.1, function()
                    if dot.Parent then dot:Destroy() end
                end)
                task.wait(0.6)
            end
        end)
    end

    -- TOP WINDOW BAR
    local TopBar = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 42),
        BackgroundColor3 = Color3.fromRGB(17, 15, 20),
        BorderSizePixel = 0,
        ZIndex = 4
    }, KeyContainer)
    Create("UICorner", {CornerRadius = UDim.new(0, 14)}, TopBar)

    Create("Frame", {
        Size = UDim2.new(1, 0, 0, 1),
        Position = UDim2.new(0, 0, 1, -1),
        BackgroundColor3 = Color3.fromRGB(36, 32, 42),
        BorderSizePixel = 0,
        ZIndex = 5
    }, TopBar)

    local dotColors = {
        Color3.fromRGB(238, 95, 86),
        Color3.fromRGB(246, 189, 65),
        Color3.fromRGB(97, 197, 84)
    }
    for i, col in ipairs(dotColors) do
        local d = Create("Frame", {
            Size = UDim2.new(0, 10, 0, 10),
            Position = UDim2.new(0, 14 + (i - 1) * 16, 0.5, -5),
            BackgroundColor3 = col,
            BorderSizePixel = 0,
            ZIndex = 5
        }, TopBar)
        Create("UICorner", {CornerRadius = UDim.new(1, 0)}, d)
    end

    Create("TextLabel", {
        Text = "Virex Hub",
        Size = UDim2.new(0, 180, 1, 0),
        Position = UDim2.new(0, 72, 0, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextColor3 = Color3.fromRGB(230, 228, 235),
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 5
    }, TopBar)

    -- CHRISTMAS COUNTDOWN IN TOP BAR (DAYS, HOURS, MINUTES, SECONDS)
    if IsChristmas then
        local XmasTopPill = Create("Frame", {
            Size = UDim2.new(0, 260, 0, 26),
            Position = UDim2.new(1, -342, 0.5, -13),
            BackgroundColor3 = Color3.fromRGB(20, 42, 28),
            BorderSizePixel = 0,
            ZIndex = 6
        }, TopBar)
        Create("UICorner", {CornerRadius = UDim.new(0, 7)}, XmasTopPill)
        Create("UIStroke", {Color = Color3.fromRGB(45, 205, 115), Thickness = 1.2}, XmasTopPill)

        local XmasCountdownLbl = Create("TextLabel", {
            Text = GetChristmasCountdownText(),
            Size = UDim2.new(1, -12, 1, 0),
            Position = UDim2.new(0, 6, 0, 0),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            TextSize = 11,
            TextColor3 = Color3.fromRGB(145, 255, 185),
            ZIndex = 7
        }, XmasTopPill)

        task.spawn(function()
            while KeySystemGui.Parent do
                XmasCountdownLbl.Text = GetChristmasCountdownText()
                task.wait(1)
            end
        end)
    end

    local MinimizeBtn = Create("TextButton", {
        Text = "—",
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        TextColor3 = WhiteColor,
        BackgroundColor3 = Color3.fromRGB(28, 25, 34),
        Size = UDim2.new(0, 28, 0, 26),
        Position = UDim2.new(1, -72, 0.5, -13),
        BorderSizePixel = 0,
        ZIndex = 5
    }, TopBar)
    Create("UICorner", {CornerRadius = UDim.new(0, 6)}, MinimizeBtn)

    local CloseButton = Create("TextButton", {
        Text = "✕",
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextColor3 = WhiteColor,
        BackgroundColor3 = Color3.fromRGB(28, 25, 34),
        Size = UDim2.new(0, 28, 0, 26),
        Position = UDim2.new(1, -38, 0.5, -13),
        BorderSizePixel = 0,
        ZIndex = 5
    }, TopBar)
    Create("UICorner", {CornerRadius = UDim.new(0, 6)}, CloseButton)

    local dragging, dragInput, dragStart, startPos
    TopBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true; dragStart = input.Position; startPos = KeyContainer.Position
            input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
        end
    end)
    TopBar.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            KeyContainer.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)

    -- =======================================================
    -- LEFT SIDEBAR (PROFILE, COPY ALL INFO, GAME SUPPORT, AUTO COUNTER)
    -- =======================================================
    local LeftPanel = Create("Frame", {
        Size = UDim2.new(0, 232, 1, -56),
        Position = UDim2.new(0, 12, 0, 49),
        BackgroundColor3 = PanelBg,
        BorderSizePixel = 0,
        ZIndex = 3
    }, KeyContainer)
    Create("UICorner", {CornerRadius = UDim.new(0, 12)}, LeftPanel)
    Create("UIStroke", {Color = Color3.fromRGB(36, 32, 42), Thickness = 1}, LeftPanel)

    local AvatarFrame = Create("Frame", {
        Size = UDim2.new(0, 66, 0, 66),
        Position = UDim2.new(0.5, -33, 0, 10),
        BackgroundColor3 = CardBg,
        BorderSizePixel = 0,
        ZIndex = 4
    }, LeftPanel)
    Create("UICorner", {CornerRadius = UDim.new(1, 0)}, AvatarFrame)
    local AvatarStroke = Create("UIStroke", {Color = ThemeColor, Thickness = 2.2}, AvatarFrame)
    RegisterKeyAccent(AvatarStroke, "Color")

    local Headshot = Create("ImageLabel", {
        Size = UDim2.new(1, -6, 1, -6),
        Position = UDim2.new(0, 3, 0, 3),
        BackgroundTransparency = 1,
        Image = "rbxthumb://type=AvatarHeadShot&id=" .. Player.UserId .. "&w=420&h=420",
        ZIndex = 4
    }, AvatarFrame)
    Create("UICorner", {CornerRadius = UDim.new(1, 0)}, Headshot)

    local function CreateSidebarCard(yPos, badgeIcon, titleText, valueText, copyable)
        local Card = Create("Frame", {
            Size = UDim2.new(1, -20, 0, 32),
            Position = UDim2.new(0, 10, 0, yPos),
            BackgroundColor3 = CardBg,
            BorderSizePixel = 0,
            ZIndex = 4
        }, LeftPanel)
        Create("UICorner", {CornerRadius = UDim.new(0, 7)}, Card)
        Create("UIStroke", {Color = Color3.fromRGB(38, 34, 46), Thickness = 1}, Card)

        local IconBox = Create("Frame", {
            Size = UDim2.new(0, 22, 0, 22),
            Position = UDim2.new(0, 6, 0.5, -11),
            BackgroundColor3 = Color3.fromRGB(34, 24, 30),
            BorderSizePixel = 0,
            ZIndex = 5
        }, Card)
        Create("UICorner", {CornerRadius = UDim.new(0, 6)}, IconBox)

        local IconLbl = Create("TextLabel", {
            Text = badgeIcon,
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            TextColor3 = ThemeColor,
            ZIndex = 6
        }, IconBox)
        RegisterKeyAccent(IconLbl, "TextColor3")

        Create("TextLabel", {
            Text = string.upper(titleText) .. (copyable and "  •  TAP TO COPY" or ""),
            Size = UDim2.new(1, -38, 0, 10),
            Position = UDim2.new(0, 34, 0, 4),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            TextSize = 8,
            TextColor3 = Color3.fromRGB(135, 130, 145),
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 5
        }, Card)

        Create("TextLabel", {
            Text = tostring(valueText),
            Size = UDim2.new(1, -38, 0, 13),
            Position = UDim2.new(0, 34, 0, 15),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            TextColor3 = WhiteColor,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 5
        }, Card)

        if copyable then
            local ClickBtn = Create("TextButton", {
                Text = "",
                Size = UDim2.new(1, 0, 1, 0),
                BackgroundTransparency = 1,
                ZIndex = 7
            }, Card)
            ClickBtn.MouseButton1Click:Connect(function()
                if setclipboard then
                    setclipboard(tostring(valueText))
                    ShowNotification(titleText .. " copied!")
                end
            end)
        end
    end

    CreateSidebarCard(82, "👤", "Display Name", Player.DisplayName, true)
    CreateSidebarCard(118, "@", "Username", "@" .. Player.Name, true)
    CreateSidebarCard(154, "⚙", "Executor", ExecutorName, false)
    CreateSidebarCard(190, "📱", "Platform", PlatformName, false)
    CreateSidebarCard(226, "#", "Account ID", tostring(Player.UserId), true)

    local CopyAllInfoBtn = Create("TextButton", {
        Text = "📋  Copy All Info",
        Size = UDim2.new(1, -20, 0, 28),
        Position = UDim2.new(0, 10, 0, 263),
        BackgroundColor3 = ThemeColor,
        BorderSizePixel = 0,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextColor3 = WhiteColor,
        AutoButtonColor = false,
        ZIndex = 5
    }, LeftPanel)
    Create("UICorner", {CornerRadius = UDim.new(0, 7)}, CopyAllInfoBtn)
    RegisterKeyAccent(CopyAllInfoBtn, "BackgroundColor3")

    CopyAllInfoBtn.MouseButton1Click:Connect(function()
        if setclipboard then
            local fullInfo = string.format(
                "Display Name: %s\nUsername: @%s\nExecutor: %s\nPlatform: %s\nAccount ID: %s",
                tostring(Player.DisplayName),
                tostring(Player.Name),
                tostring(ExecutorName),
                tostring(PlatformName),
                tostring(Player.UserId)
            )
            setclipboard(fullInfo)
            ShowNotification("All info copied to clipboard!")
        end
    end)

    -- NOW PLAYING & SUPPORT CHECK CARD
    local NowPlayingCard = Create("Frame", {
        Size = UDim2.new(1, -20, 0, 78),
        Position = UDim2.new(0, 10, 0, 297),
        BackgroundColor3 = CardBg,
        BorderSizePixel = 0,
        ZIndex = 4
    }, LeftPanel)
    Create("UICorner", {CornerRadius = UDim.new(0, 9)}, NowPlayingCard)
    Create("UIStroke", {Color = Color3.fromRGB(38, 34, 46), Thickness = 1}, NowPlayingCard)

    Create("TextLabel", {
        Text = "NOW PLAYING",
        Size = UDim2.new(1, -16, 0, 11),
        Position = UDim2.new(0, 10, 0, 5),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 8,
        TextColor3 = Color3.fromRGB(145, 140, 155),
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 5
    }, NowPlayingCard)

    local NPThumb = Create("ImageLabel", {
        Size = UDim2.new(0, 28, 0, 28),
        Position = UDim2.new(0, 10, 0, 19),
        BackgroundColor3 = Color3.fromRGB(35, 30, 42),
        Image = GetGameIconUrl(game.PlaceId),
        BorderSizePixel = 0,
        ZIndex = 5
    }, NowPlayingCard)
    Create("UICorner", {CornerRadius = UDim.new(0, 6)}, NPThumb)

    local NPGameTitle = Create("TextLabel", {
        Text = "Loading game...",
        Size = UDim2.new(1, -48, 0, 15),
        Position = UDim2.new(0, 44, 0, 19),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        TextColor3 = WhiteColor,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = 5
    }, NowPlayingCard)

    Create("TextLabel", {
        Text = "Place ID: " .. tostring(game.PlaceId),
        Size = UDim2.new(1, -48, 0, 12),
        Position = UDim2.new(0, 44, 0, 34),
        BackgroundTransparency = 1,
        Font = Enum.Font.Gotham,
        TextSize = 9,
        TextColor3 = Color3.fromRGB(150, 145, 160),
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 5
    }, NowPlayingCard)

    task.spawn(function()
        local ok, info = pcall(function()
            return MarketplaceService:GetProductInfo(game.PlaceId)
        end)
        if ok and info and info.Name then
            NPGameTitle.Text = info.Name
        else
            NPGameTitle.Text = "Unknown Experience"
        end
    end)

    local SupportPill = Create("Frame", {
        Size = UDim2.new(1, -18, 0, 20),
        Position = UDim2.new(0, 9, 1, -24),
        BackgroundColor3 = IsCurrentGameSupported and Color3.fromRGB(22, 46, 34) or Color3.fromRGB(52, 22, 26),
        BorderSizePixel = 0,
        ZIndex = 5
    }, NowPlayingCard)
    Create("UICorner", {CornerRadius = UDim.new(0, 6)}, SupportPill)
    Create("UIStroke", {
        Color = IsCurrentGameSupported and Color3.fromRGB(45, 185, 110) or Color3.fromRGB(215, 65, 75),
        Thickness = 1
    }, SupportPill)

    Create("TextLabel", {
        Text = IsCurrentGameSupported and "✓  We support this game" or "✕  We do not support this game",
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 9,
        TextColor3 = IsCurrentGameSupported and Color3.fromRGB(115, 240, 165) or Color3.fromRGB(255, 125, 130),
        ZIndex = 6
    }, SupportPill)

    -- AUTOMATIC TOTAL SUPPORTED GAMES COUNTER
    local TotalGamesCard = Create("Frame", {
        Size = UDim2.new(1, -20, 0, 36),
        Position = UDim2.new(0, 10, 1, -44),
        BackgroundColor3 = CardBg,
        BorderSizePixel = 0,
        ZIndex = 4
    }, LeftPanel)
    Create("UICorner", {CornerRadius = UDim.new(0, 9)}, TotalGamesCard)
    local totalStroke = Create("UIStroke", {Color = ThemeColor, Thickness = 1}, TotalGamesCard)
    RegisterKeyAccent(totalStroke, "Color")

    local TotalDot = Create("Frame", {
        Size = UDim2.new(0, 8, 0, 8),
        Position = UDim2.new(0, 12, 0.5, -4),
        BackgroundColor3 = ThemeColor,
        BorderSizePixel = 0,
        ZIndex = 5
    }, TotalGamesCard)
    Create("UICorner", {CornerRadius = UDim.new(1, 0)}, TotalDot)
    RegisterKeyAccent(TotalDot, "BackgroundColor3")

    Create("TextLabel", {
        Text = "TOTAL SUPPORTED GAMES",
        Size = UDim2.new(1, -60, 1, 0),
        Position = UDim2.new(0, 26, 0, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 9,
        TextColor3 = Color3.fromRGB(185, 180, 195),
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 5
    }, TotalGamesCard)

    local AutoCountValue = Create("TextLabel", {
        Text = tostring(#SupportedGamesList),
        Size = UDim2.new(0, 42, 1, 0),
        Position = UDim2.new(1, -48, 0, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBlack,
        TextSize = 14,
        TextColor3 = ThemeColor,
        TextXAlignment = Enum.TextXAlignment.Right,
        ZIndex = 5
    }, TotalGamesCard)
    RegisterKeyAccent(AutoCountValue, "TextColor3")

    -- =======================================================
    -- RIGHT CONTENT AREA
    -- =======================================================
    local RightPanel = Create("Frame", {
        Size = UDim2.new(1, -264, 1, -56),
        Position = UDim2.new(0, 252, 0, 49),
        BackgroundTransparency = 1,
        ZIndex = 3
    }, KeyContainer)

    local HeroBanner = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 74),
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundColor3 = PanelBg,
        BorderSizePixel = 0,
        ZIndex = 4
    }, RightPanel)
    Create("UICorner", {CornerRadius = UDim.new(0, 12)}, HeroBanner)
    Create("UIStroke", {Color = Color3.fromRGB(36, 32, 42), Thickness = 1}, HeroBanner)

    local LogoHolder = Create("Frame", {
        Size = UDim2.new(0, 48, 0, 48),
        Position = UDim2.new(0, 14, 0.5, -24),
        BackgroundColor3 = CardBg,
        BorderSizePixel = 0,
        ZIndex = 5
    }, HeroBanner)
    Create("UICorner", {CornerRadius = UDim.new(1, 0)}, LogoHolder)
    local logoStroke = Create("UIStroke", {Color = ThemeColor, Thickness = 1.6}, LogoHolder)
    RegisterKeyAccent(logoStroke, "Color")

    local CustomLogoImg = Create("ImageLabel", {
        Size = UDim2.new(1, -4, 1, -4),
        Position = UDim2.new(0, 2, 0, 2),
        BackgroundTransparency = 1,
        Image = MinimizedImageId,
        ScaleType = Enum.ScaleType.Crop,
        ZIndex = 6
    }, LogoHolder)
    Create("UICorner", {CornerRadius = UDim.new(1, 0)}, CustomLogoImg)

    local SubBrandLabel = Create("TextLabel", {
        Text = "VIREX HUB",
        Size = UDim2.new(1, -245, 0, 13),
        Position = UDim2.new(0, 72, 0, 11),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 9,
        TextColor3 = ThemeColor,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 5
    }, HeroBanner)
    RegisterKeyAccent(SubBrandLabel, "TextColor3")

    Create("TextLabel", {
        Text = "Best Script | Best Owner",
        Size = UDim2.new(1, -245, 0, 22),
        Position = UDim2.new(0, 72, 0, 25),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBlack,
        TextSize = 16,
        TextColor3 = WhiteColor,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 5
    }, HeroBanner)

    Create("TextLabel", {
        Text = "Verify your access key to launch Virex Hub",
        Size = UDim2.new(1, -245, 0, 14),
        Position = UDim2.new(0, 72, 0, 48),
        BackgroundTransparency = 1,
        Font = Enum.Font.Gotham,
        TextSize = 10,
        TextColor3 = Color3.fromRGB(150, 145, 160),
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 5
    }, HeroBanner)

    local DateTimePill = Create("Frame", {
        Size = UDim2.new(0, 162, 0, 46),
        Position = UDim2.new(1, -174, 0.5, -23),
        BackgroundColor3 = CardBg,
        BorderSizePixel = 0,
        ZIndex = 5
    }, HeroBanner)
    Create("UICorner", {CornerRadius = UDim.new(0, 10)}, DateTimePill)
    local dtStroke = Create("UIStroke", {Color = ThemeColor, Thickness = 1}, DateTimePill)
    RegisterKeyAccent(dtStroke, "Color")

    local LiveTimeText = Create("TextLabel", {
        Text = os.date("%H:%M:%S"),
        Size = UDim2.new(1, -16, 0, 20),
        Position = UDim2.new(0, 8, 0, 5),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBlack,
        TextSize = 14,
        TextColor3 = WhiteColor,
        TextXAlignment = Enum.TextXAlignment.Right,
        ZIndex = 6
    }, DateTimePill)

    local LiveDateText = Create("TextLabel", {
        Text = os.date("%d %B %Y • %a"),
        Size = UDim2.new(1, -16, 0, 14),
        Position = UDim2.new(0, 8, 0, 26),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 9,
        TextColor3 = ThemeColor,
        TextXAlignment = Enum.TextXAlignment.Right,
        ZIndex = 6
    }, DateTimePill)
    RegisterKeyAccent(LiveDateText, "TextColor3")

    task.spawn(function()
        while KeySystemGui.Parent do
            LiveTimeText.Text = os.date("%H:%M:%S")
            LiveDateText.Text = os.date("%d %B %Y • %a")
            task.wait(1)
        end
    end)

    -- STATUS BAR CARD
    local StatusBanner = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 52),
        Position = UDim2.new(0, 0, 0, 82),
        BackgroundColor3 = PanelBg,
        BorderSizePixel = 0,
        ZIndex = 4
    }, RightPanel)
    Create("UICorner", {CornerRadius = UDim.new(0, 11)}, StatusBanner)
    Create("UIStroke", {Color = Color3.fromRGB(36, 32, 42), Thickness = 1}, StatusBanner)

    local StatusIconBox = Create("Frame", {
        Size = UDim2.new(0, 34, 0, 34),
        Position = UDim2.new(0, 12, 0.5, -17),
        BackgroundColor3 = CardBg,
        BorderSizePixel = 0,
        ZIndex = 5
    }, StatusBanner)
    Create("UICorner", {CornerRadius = UDim.new(0, 8)}, StatusIconBox)

    Create("TextLabel", {
        Text = "🔑",
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 15,
        ZIndex = 6
    }, StatusIconBox)

    local StatusTitle = Create("TextLabel", {
        Text = "Waiting for key",
        Size = UDim2.new(1, -90, 0, 18),
        Position = UDim2.new(0, 56, 0, 8),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        TextColor3 = WhiteColor,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 5
    }, StatusBanner)

    local StatusSub = Create("TextLabel", {
        Text = "No active license detected • Enter a valid key below",
        Size = UDim2.new(1, -90, 0, 14),
        Position = UDim2.new(0, 56, 0, 27),
        BackgroundTransparency = 1,
        Font = Enum.Font.Gotham,
        TextSize = 10,
        TextColor3 = Color3.fromRGB(145, 140, 155),
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 5
    }, StatusBanner)

    local StatusIndicatorDot = Create("Frame", {
        Size = UDim2.new(0, 9, 0, 9),
        Position = UDim2.new(1, -22, 0.5, -4.5),
        BackgroundColor3 = Color3.fromRGB(245, 185, 65),
        BorderSizePixel = 0,
        ZIndex = 5
    }, StatusBanner)
    Create("UICorner", {CornerRadius = UDim.new(1, 0)}, StatusIndicatorDot)

    -- LICENSE KEY INPUT SECTION
    Create("TextLabel", {
        Text = "LICENSE KEY",
        Size = UDim2.new(1, 0, 0, 14),
        Position = UDim2.new(0, 2, 0, 142),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        TextColor3 = Color3.fromRGB(155, 150, 165),
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 4
    }, RightPanel)

    local InputFrame = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 48),
        Position = UDim2.new(0, 0, 0, 159),
        BackgroundColor3 = PanelBg,
        BorderSizePixel = 0,
        ZIndex = 4
    }, RightPanel)
    Create("UICorner", {CornerRadius = UDim.new(0, 10)}, InputFrame)
    local inputStroke = Create("UIStroke", {Color = ThemeColor, Thickness = 1.3}, InputFrame)
    RegisterKeyAccent(inputStroke, "Color")

    local InputKeyIcon = Create("TextLabel", {
        Text = "🗝",
        Size = UDim2.new(0, 34, 1, 0),
        Position = UDim2.new(0, 8, 0, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 15,
        TextColor3 = ThemeColor,
        ZIndex = 5
    }, InputFrame)
    RegisterKeyAccent(InputKeyIcon, "TextColor3")

    local KeyInput = Create("TextBox", {
        Font = Enum.Font.GothamBold,
        PlaceholderText = "Paste your Virex key here...",
        PlaceholderColor3 = Color3.fromRGB(115, 110, 125),
        Text = "",
        TextColor3 = WhiteColor,
        TextSize = 13,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 44, 0, 0),
        Size = UDim2.new(1, -124, 1, 0),
        TextXAlignment = Enum.TextXAlignment.Left,
        ClearTextOnFocus = false,
        ZIndex = 5
    }, InputFrame)

    local PasteBtn = Create("TextButton", {
        Text = "📋",
        Size = UDim2.new(0, 32, 0, 32),
        Position = UDim2.new(1, -74, 0.5, -16),
        BackgroundColor3 = CardBg,
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        TextColor3 = WhiteColor,
        BorderSizePixel = 0,
        ZIndex = 5
    }, InputFrame)
    Create("UICorner", {CornerRadius = UDim.new(0, 7)}, PasteBtn)

    local ClearBtn = Create("TextButton", {
        Text = "✕",
        Size = UDim2.new(0, 32, 0, 32),
        Position = UDim2.new(1, -38, 0.5, -16),
        BackgroundColor3 = CardBg,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextColor3 = Color3.fromRGB(200, 195, 210),
        BorderSizePixel = 0,
        ZIndex = 5
    }, InputFrame)
    Create("UICorner", {CornerRadius = UDim.new(0, 7)}, ClearBtn)

    ClearBtn.MouseButton1Click:Connect(function() KeyInput.Text = "" end)
    PasteBtn.MouseButton1Click:Connect(function() KeyInput:CaptureFocus() end)

    -- ACTION CARDS ROW: GET KEY + REDEEM KEY
    local GetKeyCard = Create("TextButton", {
        Text = "",
        Size = UDim2.new(0.485, 0, 0, 58),
        Position = UDim2.new(0, 0, 0, 216),
        BackgroundColor3 = ThemeColor,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        ZIndex = 4
    }, RightPanel)
    Create("UICorner", {CornerRadius = UDim.new(0, 11)}, GetKeyCard)
    RegisterKeyAccent(GetKeyCard, "BackgroundColor3")

    local GKIcon = Create("Frame", {
        Size = UDim2.new(0, 34, 0, 34),
        Position = UDim2.new(0, 12, 0.5, -17),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BackgroundTransparency = 0.72,
        BorderSizePixel = 0,
        ZIndex = 5
    }, GetKeyCard)
    Create("UICorner", {CornerRadius = UDim.new(0, 8)}, GKIcon)

    Create("TextLabel", {
        Text = "🔗",
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 15,
        ZIndex = 6
    }, GKIcon)

    Create("TextLabel", {
        Text = "Get Key",
        Size = UDim2.new(1, -60, 0, 18),
        Position = UDim2.new(0, 54, 0, 11),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBlack,
        TextSize = 14,
        TextColor3 = WhiteColor,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 5
    }, GetKeyCard)

    Create("TextLabel", {
        Text = "Copy Discord access link",
        Size = UDim2.new(1, -60, 0, 14),
        Position = UDim2.new(0, 54, 0, 30),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamMedium,
        TextSize = 10,
        TextColor3 = Color3.fromRGB(240, 240, 245),
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 5
    }, GetKeyCard)

    local RedeemCard = Create("TextButton", {
        Text = "",
        Size = UDim2.new(0.485, 0, 0, 58),
        Position = UDim2.new(0.515, 0, 0, 216),
        BackgroundColor3 = PanelBg,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        ZIndex = 4
    }, RightPanel)
    Create("UICorner", {CornerRadius = UDim.new(0, 11)}, RedeemCard)
    Create("UIStroke", {Color = Color3.fromRGB(45, 40, 54), Thickness = 1.2}, RedeemCard)

    local RDIcon = Create("Frame", {
        Size = UDim2.new(0, 34, 0, 34),
        Position = UDim2.new(0, 12, 0.5, -17),
        BackgroundColor3 = CardBg,
        BorderSizePixel = 0,
        ZIndex = 5
    }, RedeemCard)
    Create("UICorner", {CornerRadius = UDim.new(0, 8)}, RDIcon)

    local RDIconTxt = Create("TextLabel", {
        Text = "✓",
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBlack,
        TextSize = 16,
        TextColor3 = ThemeColor,
        ZIndex = 6
    }, RDIcon)
    RegisterKeyAccent(RDIconTxt, "TextColor3")

    local RedeemTitleLbl = Create("TextLabel", {
        Text = "Redeem Key",
        Size = UDim2.new(1, -60, 0, 18),
        Position = UDim2.new(0, 54, 0, 11),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBlack,
        TextSize = 14,
        TextColor3 = WhiteColor,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 5
    }, RedeemCard)

    Create("TextLabel", {
        Text = "Verify & unlock hub",
        Size = UDim2.new(1, -60, 0, 14),
        Position = UDim2.new(0, 54, 0, 30),
        BackgroundTransparency = 1,
        Font = Enum.Font.Gotham,
        TextSize = 10,
        TextColor3 = Color3.fromRGB(150, 145, 160),
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 5
    }, RedeemCard)

    -- SECONDARY ACTION BUTTONS BELOW GET KEY & REDEEM KEY: DISCORD & CHANGE THEME
    local DiscordBtn = Create("TextButton", {
        Text = "💬   Discord Server",
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextColor3 = WhiteColor,
        BackgroundColor3 = PanelBg,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 282),
        Size = UDim2.new(0.485, 0, 0, 42),
        AutoButtonColor = false,
        ZIndex = 4
    }, RightPanel)
    Create("UICorner", {CornerRadius = UDim.new(0, 10)}, DiscordBtn)
    Create("UIStroke", {Color = Color3.fromRGB(38, 34, 46), Thickness = 1}, DiscordBtn)

    local SwitchThemeBtn = Create("TextButton", {
        Text = "🎨   Change Theme",
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextColor3 = WhiteColor,
        BackgroundColor3 = PanelBg,
        BorderSizePixel = 0,
        Position = UDim2.new(0.515, 0, 0, 282),
        Size = UDim2.new(0.485, 0, 0, 42),
        AutoButtonColor = false,
        ZIndex = 4
    }, RightPanel)
    Create("UICorner", {CornerRadius = UDim.new(0, 10)}, SwitchThemeBtn)
    Create("UIStroke", {Color = Color3.fromRGB(38, 34, 46), Thickness = 1}, SwitchThemeBtn)

    SwitchThemeBtn.MouseButton1Click:Connect(function()
        KeySystemGui:Destroy()
        OpenThemeSelector(function()
            KeySystem:CreateKeySystem(Config)
        end)
    end)

    -- BOTTOM FOOTER BAR (CUSTOM FOUNDER INFO)
    local FooterHint = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 40),
        Position = UDim2.new(0, 0, 1, -48),
        BackgroundColor3 = PanelBg,
        BorderSizePixel = 0,
        ZIndex = 4
    }, RightPanel)
    Create("UICorner", {CornerRadius = UDim.new(0, 10)}, FooterHint)
    Create("UIStroke", {Color = Color3.fromRGB(36, 32, 42), Thickness = 1}, FooterHint)

    local FooterDot = Create("Frame", {
        Size = UDim2.new(0, 8, 0, 8),
        Position = UDim2.new(0, 14, 0.5, -4),
        BackgroundColor3 = ThemeColor,
        BorderSizePixel = 0,
        ZIndex = 5
    }, FooterHint)
    Create("UICorner", {CornerRadius = UDim.new(1, 0)}, FooterDot)
    RegisterKeyAccent(FooterDot, "BackgroundColor3")

    Create("TextLabel", {
        Text = "name = WozzyLaco  |  discord = wozzylaco  |  tiktok = wozzylaco5  |  role = Virex Hub Founder",
        Size = UDim2.new(1, -36, 1, 0),
        Position = UDim2.new(0, 28, 0, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 9,
        TextColor3 = Color3.fromRGB(225, 220, 235),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = 5
    }, FooterHint)

    -- FIVE-HOUR SESSION COUNTDOWN IN THE EMPTY SIDEBAR AREA
    local SessionTimerCard = Create("Frame", {
        Size = UDim2.new(1, -20, 0, 76),
        Position = UDim2.new(0, 10, 0, 302),
        BackgroundColor3 = CardBg,
        BorderSizePixel = 0,
        ZIndex = 4
    }, LeftPanel)
    Create("UICorner", {CornerRadius = UDim.new(0, 8)}, SessionTimerCard)
    local SessionTimerStroke = Create("UIStroke", {Color = ThemeColor, Thickness = 1}, SessionTimerCard)
    RegisterKeyAccent(SessionTimerStroke, "Color")
    Create("TextLabel", {
        Text = "KEY SESSION TIME LEFT",
        Size = UDim2.new(1, -16, 0, 18),
        Position = UDim2.new(0, 8, 0, 8),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 9,
        TextColor3 = Color3.fromRGB(150, 145, 160),
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 5
    }, SessionTimerCard)
    local SessionTimerLabel = Create("TextLabel", {
        Text = ExistingCachedSession and "00:00:00" or "Starts after key verification",
        Size = UDim2.new(1, -16, 0, 28),
        Position = UDim2.new(0, 8, 0, 30),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBlack,
        TextSize = 16,
        TextColor3 = ThemeColor,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 5
    }, SessionTimerCard)
    RegisterKeyAccent(SessionTimerLabel, "TextColor3")

    if ExistingCachedSession then
        local ContinueSessionBtn = Create("TextButton", {
            Text = "CONTINUE TO VIREX  →",
            Size = UDim2.new(1, -20, 0, 32),
            Position = UDim2.new(0, 10, 0, 386),
            BackgroundColor3 = ThemeColor,
            BorderSizePixel = 0,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            AutoButtonColor = false,
            ZIndex = 5
        }, LeftPanel)
        Create("UICorner", {CornerRadius = UDim.new(0, 7)}, ContinueSessionBtn)
        RegisterKeyAccent(ContinueSessionBtn, "BackgroundColor3")
        ContinueSessionBtn.MouseButton1Click:Connect(function()
            KeySystemGui:Destroy()
            MainScriptCallback(true)
        end)
        task.spawn(function()
            while KeySystemGui.Parent and SessionTimerLabel.Parent do
                local remaining = math.max(0, ExistingCachedSession.expires - os.time())
                local hours = math.floor(remaining / 3600)
                local minutes = math.floor((remaining % 3600) / 60)
                local seconds = remaining % 60
                SessionTimerLabel.Text = string.format("%02d:%02d:%02d", hours, minutes, seconds)
                if remaining <= 0 then
                    SessionTimerLabel.Text = "00:00:00  •  EXPIRED"
                    ContinueSessionBtn:Destroy()
                    break
                end
                task.wait(1)
            end
        end)
    end

    -- MINIMIZED FLOATING BUTTON (ID: 87864407653342)
    local MinimizedBtn = Create("ImageButton", {
        Image = MinimizedImageId,
        BackgroundColor3 = ThemeColor,
        Size = UDim2.new(0, 74, 0, 74),
        Position = UDim2.new(0, 50, 0, 50),
        BorderSizePixel = 0,
        Visible = false,
        Active = true,
        ScaleType = Enum.ScaleType.Crop,
        ZIndex = 50
    }, KeySystemGui)
    Create("UICorner", {CornerRadius = UDim.new(1, 0)}, MinimizedBtn)
    local minStroke = Create("UIStroke", {Color = ThemeColor, Thickness = 2}, MinimizedBtn)
    RegisterKeyAccent(MinimizedBtn, "BackgroundColor3")
    RegisterKeyAccent(minStroke, "Color")

    local mDragging, mDragInput, mDragStart, mStartPos, mMoved
    MinimizedBtn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            mDragging = true; mMoved = false; mDragStart = input.Position; mStartPos = MinimizedBtn.Position
            input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then mDragging = false end end)
        end
    end)
    MinimizedBtn.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            mDragInput = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == mDragInput and mDragging then
            local delta = input.Position - mDragStart
            if delta.Magnitude > 4 then mMoved = true end
            MinimizedBtn.Position = UDim2.new(mStartPos.X.Scale, mStartPos.X.Offset + delta.X, mStartPos.Y.Scale, mStartPos.Y.Offset + delta.Y)
        end
    end)

    local function setBannerStatus(title, sub, dotColor)
        StatusTitle.Text = title
        StatusSub.Text = sub
        StatusIndicatorDot.BackgroundColor3 = dotColor
        task.delay(2.8, function()
            if KeySystemGui.Parent and not isVerifying then
                StatusTitle.Text = "Waiting for key"
                StatusSub.Text = "No active license detected • Enter a valid key below"
                StatusIndicatorDot.BackgroundColor3 = Color3.fromRGB(245, 185, 65)
            end
        end)
    end

    DiscordBtn.MouseButton1Click:Connect(function()
        if setclipboard then
            setclipboard(DiscordLink)
            ShowNotification("Discord link copied!")
        end
    end)

    GetKeyCard.MouseButton1Click:Connect(function()
        if setclipboard then
            setclipboard(DiscordLink)
            ShowNotification("Key link copied to clipboard!")
            setBannerStatus("Link copied", "Join our Discord server to get your key", ThemeColor)
        end
    end)

    CloseButton.MouseButton1Click:Connect(function()
        TweenService:Create(KeyContainer, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 0)}):Play()
        task.wait(0.3)
        KeySystemGui:Destroy()
    end)

    MinimizeBtn.MouseButton1Click:Connect(function()
        KeyContainer.Visible = false
        MinimizedBtn.Visible = true
        MinimizedBtn.Size = UDim2.new(0, 0, 0, 0)
        TweenService:Create(MinimizedBtn, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, 74, 0, 74)}):Play()
    end)

    MinimizedBtn.MouseButton1Click:Connect(function()
        if mMoved then return end
        TweenService:Create(MinimizedBtn, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {Size = UDim2.new(0, 0, 0, 0)}):Play()
        task.wait(0.3)
        MinimizedBtn.Visible = false
        KeyContainer.Visible = true
        KeyContainer.Size = UDim2.new(0, 0, 0, 0)
        TweenService:Create(KeyContainer, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = KContainerSize}):Play()
    end)

    RedeemCard.MouseButton1Click:Connect(function()
        if isVerifying then return end
        local inputKey = KeyInput.Text
        if inputKey == "" then
            setBannerStatus("Empty key", "Please enter a license key first", Color3.fromRGB(235, 75, 75))
            local origInputPos = InputFrame.Position
            for i = 1, 6 do
                InputFrame.Position = origInputPos + UDim2.new(0, (i % 2 == 0 and 8 or -8), 0, 0)
                task.wait(0.04)
            end
            InputFrame.Position = origInputPos
            return
        end

        isVerifying = true
        RedeemTitleLbl.Text = "Verifying..."
        setBannerStatus("Checking license", "Validating your key with Virex servers...", Color3.fromRGB(245, 185, 65))
        task.wait(0.75)

        if ValidateKey(inputKey, Keys) then
            SaveCachedKey(inputKey)
            RedeemTitleLbl.Text = "Verified!"
            StatusTitle.Text = "Access Granted"
            StatusSub.Text = "Welcome to Virex Hub! Loading interface..."
            StatusIndicatorDot.BackgroundColor3 = Color3.fromRGB(65, 225, 130)
            ShowNotification("Key verified! Loading Virex Hub...")
            task.wait(0.9)
            KeySystemGui:Destroy()
            MainScriptCallback(true)
        else
            RedeemTitleLbl.Text = "Redeem Key"
            setBannerStatus("Invalid key", "The key you entered is incorrect or expired", Color3.fromRGB(235, 75, 75))
            local origPos = KeyContainer.Position
            for i = 1, 8 do
                KeyContainer.Position = origPos + UDim2.new(0, (i % 2 == 0 and 12 or -12), 0, 0)
                task.wait(0.04)
            end
            KeyContainer.Position = origPos
        end
        isVerifying = false
    end)

    KeyContainer.Size = UDim2.new(0, 0, 0, 0)
    TweenService:Create(KeyContainer, TweenInfo.new(0.65, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = KContainerSize}):Play()
end

-- =======================================================
-- LAUNCHER
-- =======================================================
local LauncherKeys = {"VirexStudios", "VirexOnTop", "VirexHub"}
local CachedSessionAtLaunch = GetCachedKeyData(LauncherKeys)

if CachedSessionAtLaunch then
    -- Keep the verified 5-hour session, but let the user choose a theme
    -- every time the script is launched again.
    ActiveKeySessionExpires = CachedSessionAtLaunch.expires
    OpenThemeSelector(function()
        OpenVirexHubLoader()
    end)
else
    OpenThemeSelector(function()
        KeySystem:CreateKeySystem({
            Keys = LauncherKeys,
            MainScriptCallback = function(success)
                if success then
                    OpenVirexHubLoader()
                end
            end
        })
    end)
end
