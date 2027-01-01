-- MoonVex Hub | Custom Key + Supported Games UI
-- UI rebuilt from scratch. The supported-game registry and game scripts
-- still use the URLs supplied in the original loader.

local KEY = "MVHONTOP" -- Replace with your own key validation system before public release.
local KEY_FILE = "MoonVex/MoonVexKey.txt"
local DISCORD = "https://discord.gg/9eFf93Kg8D"
local ROOT = "https://raw.githubusercontent.com/silencedevs/SilenceScripts/refs/heads/main/"
local CACHE = "MoonVex/Cache/"

local Players = game:GetService("Players")
local MarketplaceService = game:GetService("MarketplaceService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

local function getExecutor()
    local name = "Unknown"
    pcall(function()
        if type(identifyexecutor) == "function" then
            name = identifyexecutor()
        elseif type(getexecutorname) == "function" then
            name = getexecutorname()
        end
    end)
    return tostring(name)
end

local function getPlatform()
    if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
        return "Mobile"
    elseif UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled then
        return "Console"
    end
    return "Desktop"
end

local function ensureFolder(path)
    if type(isfolder) ~= "function" or type(makefolder) ~= "function" then return end
    local current = ""
    for folder in string.gmatch(path, "([^/]+)/") do
        current ..= folder
        pcall(function()
            if not isfolder(current) then makefolder(current) end
        end)
        current ..= "/"
    end
end

local function saveFile(path, value)
    pcall(function()
        ensureFolder(path)
        writefile(path, value)
    end)
end

local function readSavedKey()
    local result
    pcall(function()
        if isfile(KEY_FILE) then result = readfile(KEY_FILE) end
    end)
    return result
end

local function validKey(value)
    return type(value) == "string"
        and string.lower(value:gsub("%s+", "")) == string.lower(KEY)
end

local function fetchSupported()
    local source = game:HttpGet(ROOT .. "Loader/Supported.luau")
    local chunk = loadstring(source)
    assert(chunk, "Supported games registry could not be compiled")
    chunk()
    local env = type(getgenv) == "function" and getgenv() or _G
    return env.supported
end

local supported = {}
local registryError
local ok, result = pcall(fetchSupported)
if ok and type(result) == "table" then
    supported = result
else
    registryError = tostring(result)
end

local function gameName(placeId)
    local name = "Place ID: " .. tostring(placeId)
    pcall(function()
        local info = MarketplaceService:GetProductInfo(placeId)
        if info and info.Name then name = info.Name end
    end)
    return name
end

-- Remove an older copy of this UI.
local parent
pcall(function()
    if type(gethui) == "function" then parent = gethui() end
end)
parent = parent or game:GetService("CoreGui")
pcall(function()
    local old = parent:FindFirstChild("MoonVexHubUI")
    if old then old:Destroy() end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "MoonVexHubUI"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = parent

local C = {
    bg = Color3.fromRGB(15, 15, 18),
    panel = Color3.fromRGB(24, 24, 29),
    panel2 = Color3.fromRGB(32, 32, 38),
    line = Color3.fromRGB(52, 52, 61),
    red = Color3.fromRGB(225, 35, 48),
    redDark = Color3.fromRGB(105, 25, 34),
    white = Color3.fromRGB(245, 245, 248),
    muted = Color3.fromRGB(155, 155, 166),
    green = Color3.fromRGB(65, 205, 125),
}

local function make(class, props, parentObject)
    local object = Instance.new(class)
    for key, value in pairs(props or {}) do object[key] = value end
    object.Parent = parentObject
    return object
end

local function corner(object, radius)
    make("UICorner", {CornerRadius = UDim.new(0, radius or 12)}, object)
end

local function stroke(object, color, thickness, transparency)
    make("UIStroke", {
        Color = color or C.line,
        Thickness = thickness or 1,
        Transparency = transparency or 0
    }, object)
end

local function label(parentObject, text, size, position, dimensions, color, font)
    return make("TextLabel", {
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = color or C.white,
        TextSize = size or 14,
        Font = font or Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        Position = position,
        Size = dimensions,
        TextTruncate = Enum.TextTruncate.AtEnd
    }, parentObject)
end

local function button(parentObject, text, position, dimensions, color)
    local b = make("TextButton", {
        AutoButtonColor = true,
        BackgroundColor3 = color or C.panel2,
        Text = text,
        TextColor3 = C.white,
        TextSize = 14,
        Font = Enum.Font.GothamSemibold,
        Position = position,
        Size = dimensions,
        BorderSizePixel = 0
    }, parentObject)
    corner(b, 10)
    return b
end

local window = make("Frame", {
    Name = "Window",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(790, 500),
    BackgroundColor3 = C.bg,
    BorderSizePixel = 0
}, gui)
corner(window, 22)
stroke(window, Color3.fromRGB(70, 42, 48), 1.5)

-- Responsive sizing for smaller screens.
local function resize()
    local camera = workspace.CurrentCamera
    if not camera then return end
    local viewport = camera.ViewportSize
    local scale = math.min(1, (viewport.X - 24) / 790, (viewport.Y - 24) / 500)
    window.Size = UDim2.fromOffset(math.floor(790 * scale), math.floor(500 * scale))
end
resize()
if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(resize)
end

-- Dragging.
local dragging, dragInput, dragStart, startPos
local topBar = make("Frame", {
    BackgroundTransparency = 1,
    Size = UDim2.new(1, -24, 0, 48),
    Position = UDim2.fromOffset(12, 8)
}, window)

topBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = window.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
topBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart
        window.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

label(topBar, "M", 25, UDim2.fromOffset(5, 0), UDim2.fromOffset(38, 42), C.red, Enum.Font.GothamBlack)
label(topBar, "MOONVEX", 16, UDim2.fromOffset(45, 0), UDim2.fromOffset(160, 42), C.white, Enum.Font.GothamBold)
label(topBar, "HUB", 11, UDim2.fromOffset(137, 2), UDim2.fromOffset(50, 38), C.red, Enum.Font.GothamBold)

local minimize = button(topBar, "—", UDim2.new(1, -76, 0, 5), UDim2.fromOffset(32, 32))
local close = button(topBar, "×", UDim2.new(1, -38, 0, 5), UDim2.fromOffset(32, 32), Color3.fromRGB(65, 30, 36))
local minimized = false
minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    window.Size = minimized and UDim2.fromOffset(790, 64) or UDim2.fromOffset(790, 500)
    if minimized then
        for _, child in ipairs(window:GetChildren()) do
            if child ~= topBar and child ~= minimize and child ~= close then
                if child:IsA("GuiObject") then child.Visible = false end
            end
        end
    else
        for _, child in ipairs(window:GetChildren()) do
            if child ~= topBar and child ~= minimize and child ~= close then
                if child:IsA("GuiObject") then child.Visible = true end
            end
        end
        resize()
    end
end)
close.MouseButton1Click:Connect(function() gui:Destroy() end)

local body = make("Frame", {
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(14, 62),
    Size = UDim2.new(1, -28, 1, -76)
}, window)

local left = make("Frame", {
    BackgroundColor3 = C.panel,
    Size = UDim2.new(0, 245, 1, 0),
    BorderSizePixel = 0
}, body)
corner(left, 17)

local avatar = make("ImageLabel", {
    BackgroundColor3 = C.panel2,
    Position = UDim2.fromOffset(78, 18),
    Size = UDim2.fromOffset(88, 88),
    Image = "",
    BorderSizePixel = 0
}, left)
corner(avatar, 44)
pcall(function()
    avatar.Image = Players:GetUserThumbnailAsync(
        LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150
    )
end)

label(left, LocalPlayer.DisplayName, 17, UDim2.fromOffset(12, 112), UDim2.new(1, -24, 0, 25), C.white, Enum.Font.GothamBold).TextXAlignment = Enum.TextXAlignment.Center
label(left, "@" .. LocalPlayer.Name, 12, UDim2.fromOffset(12, 137), UDim2.new(1, -24, 0, 20), C.muted).TextXAlignment = Enum.TextXAlignment.Center

local info = make("Frame", {
    BackgroundColor3 = C.panel2,
    Position = UDim2.fromOffset(12, 174),
    Size = UDim2.new(1, -24, 0, 154),
    BorderSizePixel = 0
}, left)
corner(info, 13)

local function infoRow(y, title, value)
    label(info, title, 12, UDim2.fromOffset(13, y), UDim2.fromOffset(82, 34), C.muted, Enum.Font.GothamMedium)
    label(info, value, 12, UDim2.new(0, 94, 0, y), UDim2.new(1, -106, 0, 34), C.white, Enum.Font.GothamSemibold).TextXAlignment = Enum.TextXAlignment.Right
    if y < 100 then
        make("Frame", {
            BackgroundColor3 = C.line,
            BorderSizePixel = 0,
            Position = UDim2.fromOffset(12, y + 34),
            Size = UDim2.new(1, -24, 0, 1)
        }, info)
    end
end
infoRow(8, "USER ID", tostring(LocalPlayer.UserId))
infoRow(58, "EXECUTOR", getExecutor())
infoRow(108, "PLATFORM", getPlatform())

local currentCard = make("Frame", {
    BackgroundColor3 = C.panel2,
    Position = UDim2.fromOffset(12, 342),
    Size = UDim2.new(1, -24, 0, 70),
    BorderSizePixel = 0
}, left)
corner(currentCard, 13)
label(currentCard, "CURRENT EXPERIENCE", 10, UDim2.fromOffset(12, 7), UDim2.new(1, -24, 0, 18), C.muted, Enum.Font.GothamBold)
label(currentCard, gameName(game.PlaceId), 12, UDim2.fromOffset(12, 28), UDim2.new(1, -24, 0, 30), C.white, Enum.Font.GothamSemibold)

local right = make("Frame", {
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(260, 0),
    Size = UDim2.new(1, -260, 1, 0)
}, body)

local banner = make("Frame", {
    BackgroundColor3 = Color3.fromRGB(48, 20, 28),
    Size = UDim2.new(1, 0, 0, 104),
    BorderSizePixel = 0
}, right)
corner(banner, 16)
make("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(65, 22, 32)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(24, 24, 30))
    }),
    Rotation = 0
}, banner)
label(banner, "MOONVEX HUB", 22, UDim2.fromOffset(20, 18), UDim2.new(1, -40, 0, 34), C.white, Enum.Font.GothamBlack)
label(banner, "A cleaner way to access supported experiences.", 12, UDim2.fromOffset(21, 54), UDim2.new(1, -42, 0, 22), C.muted)

label(banner, "EXECUTOR: " .. getExecutor(), 10, UDim2.fromOffset(21, 78), UDim2.new(0.65, -20, 0, 17), C.white, Enum.Font.GothamSemibold)
local status = label(banner, "● READY", 11, UDim2.new(1, -125, 1, -29), UDim2.fromOffset(110, 20), C.green, Enum.Font.GothamBold)
status.TextXAlignment = Enum.TextXAlignment.Right

local keyPage = make("Frame", {
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(0, 118),
    Size = UDim2.new(1, 0, 1, -118)
}, right)

local gamesPage = make("Frame", {
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(0, 118),
    Size = UDim2.new(1, 0, 1, -118),
    Visible = false
}, right)

local pageTitle = label(keyPage, "KEY AUTHENTICATION", 15, UDim2.fromOffset(4, 5), UDim2.new(1, -8, 0, 28), C.white, Enum.Font.GothamBold)
label(keyPage, "Enter your access key to unlock the game list.", 12, UDim2.fromOffset(4, 34), UDim2.new(1, -8, 0, 22), C.muted)

local keyBox = make("TextBox", {
    BackgroundColor3 = C.panel2,
    Position = UDim2.fromOffset(0, 76),
    Size = UDim2.new(1, 0, 0, 48),
    PlaceholderText = "Enter your MoonVex key",
    PlaceholderColor3 = C.muted,
    Text = "",
    TextColor3 = C.white,
    TextSize = 14,
    Font = Enum.Font.Gotham,
    ClearTextOnFocus = false,
    BorderSizePixel = 0
}, keyPage)
corner(keyBox, 12)
stroke(keyBox, C.line, 1)

local check = button(keyPage, "UNLOCK MOONVEX", UDim2.fromOffset(0, 137), UDim2.new(1, 0, 0, 48), C.red)
local getKey = button(keyPage, "COPY DISCORD INVITE", UDim2.fromOffset(0, 197), UDim2.new(0.49, -5, 0, 42))
local tutorial = button(keyPage, "HOW TO USE", UDim2.new(0.51, 5, 0, 197), UDim2.new(0.49, -5, 0, 42))
local keyMessage = label(keyPage, "Your key is stored locally on this device.", 11, UDim2.fromOffset(4, 250), UDim2.new(1, -8, 0, 24), C.muted)

getKey.MouseButton1Click:Connect(function()
    local copied = pcall(function() setclipboard(DISCORD) end)
    keyMessage.Text = copied and "Discord invite copied to clipboard." or ("Discord: " .. DISCORD)
end)
tutorial.MouseButton1Click:Connect(function()
    keyMessage.Text = "Enter your key, unlock the hub, then select a supported experience."
end)

local gamesHeading = label(gamesPage, "SUPPORTED GAMES", 15, UDim2.fromOffset(4, 3), UDim2.new(1, -8, 0, 28), C.white, Enum.Font.GothamBold)
local gameStatus = label(gamesPage, "", 11, UDim2.fromOffset(4, 31), UDim2.new(1, -8, 0, 22), C.muted)

local currentStatus = make("Frame", {
    BackgroundColor3 = C.panel2,
    Position = UDim2.fromOffset(0, 58),
    Size = UDim2.new(1, 0, 0, 58),
    BorderSizePixel = 0
}, gamesPage)
corner(currentStatus, 12)
label(currentStatus, "CURRENT GAME", 10, UDim2.fromOffset(12, 5), UDim2.new(1, -24, 0, 17), C.muted, Enum.Font.GothamBold)
local currentName = label(currentStatus, gameName(game.PlaceId), 12, UDim2.fromOffset(12, 24), UDim2.new(0.68, -12, 0, 25), C.white, Enum.Font.GothamSemibold)
local currentBadge = label(currentStatus, "CHECKING", 10, UDim2.new(0.7, 0, 0, 20), UDim2.new(0.28, -10, 0, 24), C.muted, Enum.Font.GothamBold)
currentBadge.TextXAlignment = Enum.TextXAlignment.Right

local launch = button(gamesPage, "EXECUTE CURRENT GAME", UDim2.new(0, 0, 0, 126), UDim2.new(1, 0, 0, 42), C.red)
local listTitle = label(gamesPage, "AVAILABLE EXPERIENCES", 10, UDim2.fromOffset(4, 177), UDim2.new(1, -8, 0, 20), C.muted, Enum.Font.GothamBold)

local list = make("ScrollingFrame", {
    BackgroundColor3 = C.panel,
    Position = UDim2.fromOffset(0, 202),
    Size = UDim2.new(1, 0, 1, -202),
    BorderSizePixel = 0,
    ScrollBarThickness = 4,
    ScrollBarImageColor3 = C.red,
    CanvasSize = UDim2.fromOffset(0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y
}, gamesPage)
corner(list, 12)
make("UIPadding", {
    PaddingTop = UDim.new(0, 7),
    PaddingBottom = UDim.new(0, 7),
    PaddingLeft = UDim.new(0, 7),
    PaddingRight = UDim.new(0, 7)
}, list)
make("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, list)

local placeIds = {}
for id, url in pairs(supported) do
    if type(url) == "string" then
        table.insert(placeIds, id)
    end
end
table.sort(placeIds, function(a, b) return tonumber(a) < tonumber(b) end)

for index, id in ipairs(placeIds) do
    local row = make("Frame", {
        BackgroundColor3 = C.panel2,
        Size = UDim2.new(1, -2, 0, 42),
        BorderSizePixel = 0,
        LayoutOrder = index
    }, list)
    corner(row, 9)
    label(row, gameName(id), 11, UDim2.fromOffset(10, 0), UDim2.new(1, -100, 1, 0), C.white, Enum.Font.GothamMedium)
    local badge = label(row, "SUPPORTED", 9, UDim2.new(1, -91, 0, 0), UDim2.fromOffset(82, 42), C.green, Enum.Font.GothamBold)
    badge.TextXAlignment = Enum.TextXAlignment.Right
end

if registryError then
    gameStatus.Text = "Could not load game registry. Check your connection."
elseif #placeIds == 0 then
    gameStatus.Text = "No supported experiences were returned by the registry."
else
    gameStatus.Text = tostring(#placeIds) .. " supported experiences in the registry."
end

local currentUrl = supported[game.PlaceId]
if currentUrl then
    currentBadge.Text = "● SUPPORTED"
    currentBadge.TextColor3 = C.green
    status.Text = "● SUPPORTED"
else
    currentBadge.Text = "● UNSUPPORTED"
    currentBadge.TextColor3 = C.red
    status.Text = "● UNSUPPORTED"
end

local function showGames()
    keyPage.Visible = false
    gamesPage.Visible = true
end

local function unlock(value)
    if not validKey(value) then
        keyMessage.Text = "Invalid key. Please check and try again."
        keyMessage.TextColor3 = C.red
        return
    end
    saveFile(KEY_FILE, value)
    keyMessage.Text = "Key accepted. Loading supported games..."
    keyMessage.TextColor3 = C.green
    showGames()
end

check.MouseButton1Click:Connect(function() unlock(keyBox.Text) end)
keyBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then unlock(keyBox.Text) end
end)

launch.MouseButton1Click:Connect(function()
    local url = supported[game.PlaceId]
    if type(url) ~= "string" then
        currentBadge.Text = "● UNSUPPORTED"
        currentBadge.TextColor3 = C.red
        return
    end
    launch.Text = "LOADING..."
    launch.Active = false
    task.spawn(function()
        local success, problem = pcall(function()
            local source = game:HttpGet(url)
            local chunk = loadstring(source)
            assert(chunk, "Game script could not be compiled")
            chunk()
        end)
        launch.Active = true
        launch.Text = success and "EXECUTED" or "EXECUTE CURRENT GAME"
        if not success then
            warn("[MoonVex] Game script failed: " .. tostring(problem))
        end
    end)
end)

local cached = readSavedKey()
if validKey(cached) then
    showGames()
else
    keyPage.Visible = true
end
