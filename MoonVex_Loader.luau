local KEY = "SLNC" -- kendi key'ini yaz
local KEY_FILE = "MoonVex/Key.txt"
local LOGO = "rbxassetid://94146724824667"

-- DESTEKLENEN OYUNLAR: Url kısmına script'inin raw linkini yapıştır
local GAMES = {
    {
        Name = "Muscle Legends",
        PlaceId = 3623096087,
        Url = "BURAYA_SCRIPT_URL",
        Image = "", -- boş bırakırsan oyunun kendi resmi gelir
    },
}

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local MarketplaceService = game:GetService("MarketplaceService")
local StarterGui = game:GetService("StarterGui")
local player = Players.LocalPlayer
local environment = type(getgenv) == "function" and getgenv() or _G

if environment.MoonVexGui then
    pcall(function() environment.MoonVexGui:Destroy() end)
end

local RED = Color3.fromRGB(229, 36, 42)
local BG = Color3.fromRGB(18, 18, 22)
local PANEL = Color3.fromRGB(28, 28, 34)
local WHITE = Color3.fromRGB(240, 240, 240)
local GRAY = Color3.fromRGB(150, 150, 160)

local function create(class, props, parent)
    local object = Instance.new(class)
    for name, value in pairs(props) do
        object[name] = value
    end
    object.Parent = parent
    return object
end

local function round(object, radius)
    create("UICorner", {CornerRadius = radius or UDim.new(0, 10)}, object)
end

local function label(parent, text, x, y, w, h, size, color)
    return create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(x, y),
        Size = UDim2.fromOffset(w, h),
        Text = text,
        TextSize = size,
        TextColor3 = color or WHITE,
        Font = Enum.Font.GothamMedium,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, parent)
end

local function button(parent, text, x, y, w, h, color)
    local object = create("TextButton", {
        Position = UDim2.fromOffset(x, y),
        Size = UDim2.fromOffset(w, h),
        BackgroundColor3 = color,
        Text = text,
        TextSize = 14,
        TextColor3 = WHITE,
        Font = Enum.Font.GothamBold,
    }, parent)
    round(object)
    return object
end

local function notify(text)
    pcall(function()
        StarterGui:SetCore("SendNotification", {Title = "MoonVex", Text = text, Duration = 6})
    end)
end

local function executorName()
    local ok, name = pcall(function()
        return (identifyexecutor or getexecutorname)()
    end)
    return ok and name and tostring(name) or "Unknown"
end

local gui = create("ScreenGui", {Name = "MoonVexLoader", ResetOnSpawn = false}, nil)
local ok = pcall(function()
    gui.Parent = gethui and gethui() or game:GetService("CoreGui")
end)
if not ok or not gui.Parent then
    gui.Parent = player:WaitForChild("PlayerGui")
end
environment.MoonVexGui = gui

-- Sürükleme
local function draggable(handle, target)
    local dragging, startInput, startPosition, moved = false, nil, nil, false
    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging, moved = true, false
            startInput, startPosition = input.Position, target.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    local connection = UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - startInput
            if delta.Magnitude > 6 then
                moved = true
            end
            target.Position = UDim2.new(
                startPosition.X.Scale, startPosition.X.Offset + delta.X,
                startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
            )
        end
    end)
    gui.Destroying:Connect(function() connection:Disconnect() end)
    return function() return moved end
end

-- Küçük "mv" karesi
local mini = button(gui, "mv", 0, 0, 55, 55, BG)
mini.Position = UDim2.new(0, 20, 0.5, -27)
mini.TextSize = 22
mini.Visible = false
create("UIStroke", {Color = RED, Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, mini)

local current
local miniMoved = draggable(mini, mini)
mini.Activated:Connect(function()
    if not miniMoved() then
        mini.Visible = false
        current.Visible = true
    end
end)

local function window(title)
    local frame = create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(460, 270),
        BackgroundColor3 = BG,
        Active = true,
    }, gui)
    round(frame, UDim.new(0, 14))
    create("UIStroke", {Color = RED, Thickness = 1.5}, frame)

    -- Küçük ekranlara sığsın
    local camera = workspace.CurrentCamera
    local scale = math.min(1, (camera.ViewportSize.X - 20) / 460, (camera.ViewportSize.Y - 20) / 270)
    create("UIScale", {Scale = scale}, frame)

    local top = create("Frame", {Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1, Active = true}, frame)
    create("ImageLabel", {Position = UDim2.fromOffset(12, 8), Size = UDim2.fromOffset(24, 24), BackgroundTransparency = 1, Image = LOGO}, top)
    label(top, title, 44, 0, 300, 40, 16).TextXAlignment = Enum.TextXAlignment.Left
    draggable(top, frame)

    button(top, "-", 390, 7, 27, 27, PANEL).Activated:Connect(function()
        frame.Visible = false
        mini.Visible = true
    end)
    button(top, "X", 422, 7, 27, 27, RED).Activated:Connect(function()
        gui:Destroy()
    end)

    -- Sol profil paneli
    local side = create("Frame", {Position = UDim2.fromOffset(10, 45), Size = UDim2.fromOffset(130, 215), BackgroundColor3 = PANEL}, frame)
    round(side)
    local avatar = create("ImageLabel", {Position = UDim2.fromOffset(25, 15), Size = UDim2.fromOffset(80, 80), BackgroundColor3 = BG}, side)
    round(avatar, UDim.new(1, 0))
    create("UIStroke", {Color = RED, Thickness = 2}, avatar)
    task.spawn(function()
        local done, image = pcall(function()
            return Players:GetUserThumbnailAsync(player.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
        end)
        if done then avatar.Image = image end
    end)
    label(side, player.DisplayName, 5, 105, 120, 20, 15)
    label(side, "@" .. player.Name, 5, 125, 120, 16, 12, GRAY)
    label(side, "Executor", 5, 158, 120, 16, 12, GRAY)
    label(side, executorName(), 5, 176, 120, 20, 14, RED)

    current = frame
    return frame
end

local function runScript(info)
    if not string.match(info.Url, "^https?://") then
        notify("Script URL henüz eklenmedi.")
        return false
    end
    local done, source = pcall(function()
        return game:HttpGet(info.Url)
    end)
    local run = done and loadstring(source)
    if not run then
        notify("İndirme başarısız, URL'yi kontrol et.")
        return false
    end
    gui:Destroy()
    task.spawn(run)
    return true
end

-- Desteklenen oyunlar ekranı
local function showGames()
    local frame = window("MoonVex - Supported Games")
    local list = create("ScrollingFrame", {
        Position = UDim2.fromOffset(150, 45),
        Size = UDim2.fromOffset(300, 215),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
    }, frame)
    create("UIListLayout", {Padding = UDim.new(0, 8)}, list)

    for _, info in ipairs(GAMES) do
        local card = create("Frame", {Size = UDim2.fromOffset(292, 90), BackgroundColor3 = PANEL}, list)
        round(card)
        local picture = create("ImageLabel", {Position = UDim2.fromOffset(8, 8), Size = UDim2.fromOffset(74, 74), BackgroundColor3 = BG, Image = info.Image}, card)
        round(picture)
        if info.Image == "" then
            task.spawn(function()
                local done, data = pcall(function()
                    return MarketplaceService:GetProductInfo(info.PlaceId)
                end)
                if done then picture.Image = "rbxassetid://" .. data.IconImageAssetId end
            end)
        end
        label(card, info.Name, 92, 14, 190, 20, 15).TextXAlignment = Enum.TextXAlignment.Left
        local here = game.PlaceId == info.PlaceId
        local play = button(card, here and "Execute" or "Bu oyunda değilsin", 92, 46, 190, 30, here and RED or BG)
        local busy = false
        play.Activated:Connect(function()
            if busy then return end
            if not here then
                notify("Önce " .. info.Name .. " oyununa gir.")
                return
            end
            busy = true
            play.Text = "Yükleniyor..."
            if not runScript(info) then
                busy = false
                play.Text = "Execute"
            end
        end)
    end
end

-- Key ekranı
local function isValid(key)
    return type(key) == "string" and string.lower((string.gsub(key, "%s", ""))) == string.lower(KEY)
end

local function showKey()
    local frame = window("MoonVex - Key System")
    label(frame, "Enter the key to use MoonVex.", 150, 65, 300, 20, 14, GRAY)
    local box = create("TextBox", {
        Position = UDim2.fromOffset(165, 105),
        Size = UDim2.fromOffset(270, 40),
        BackgroundColor3 = PANEL,
        PlaceholderText = "Key...",
        Text = "",
        TextSize = 15,
        TextColor3 = WHITE,
        Font = Enum.Font.Gotham,
        ClearTextOnFocus = false,
    }, frame)
    round(box)
    button(frame, "Check Key", 165, 160, 270, 40, RED).Activated:Connect(function()
        if not isValid(box.Text) then
            notify("Yanlış key!")
            return
        end
        pcall(function()
            if not isfolder("MoonVex") then makefolder("MoonVex") end
            writefile(KEY_FILE, box.Text)
        end)
        frame:Destroy()
        showGames()
    end)
end

local saved
pcall(function()
    saved = isfile(KEY_FILE) and readfile(KEY_FILE) or nil
end)

if isValid(saved) then
    showGames()
else
    showKey()
end
