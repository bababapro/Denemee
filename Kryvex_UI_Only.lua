--[[
    Kryvex - UI Only
    Blade Ball için sadece arayüz (tüm özellikler kaldırıldı)
]]

pcall(function()
    local old = getgenv().Kryvex_UIRef
    if old and type(old.unload) == "function" and not old._unloaded then
        pcall(function() old:unload() end)
        task.wait(0.5)
    end
    for _, f in ipairs(getgenv().Kryvex_UnloadHooks or {}) do pcall(f) end
    getgenv().Kryvex_UnloadHooks = {}
end)

local G = getgenv()
G.Kryvex_Loaded = false
G.Kryvex_UnloadHooks = G.Kryvex_UnloadHooks or {}

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local LP = Players.LocalPlayer

local LOGO = "rbxassetid://107391174248131"
local TOGGLE_KEY = Enum.KeyCode.RightShift

local W, H = 640, 420
local WHITE = Color3.new(1, 1, 1)
local BLACK = Color3.new(0, 0, 0)

local Theme = {
    bg      = Color3.fromRGB(8, 8, 10),
    panel   = Color3.fromRGB(14, 14, 17),
    card    = Color3.fromRGB(20, 20, 24),
    line    = Color3.fromRGB(55, 55, 62),
    accent  = Color3.fromRGB(140, 100, 255),
    soft    = Color3.fromRGB(230, 230, 236),
    mute    = Color3.fromRGB(140, 140, 150),
    success = Color3.fromRGB(80, 220, 140),
    danger  = Color3.fromRGB(255, 70, 85),
}

local function new(class, props, children)
    local o = Instance.new(class)
    for k, v in pairs(props or {}) do
        if k ~= "Parent" then o[k] = v end
    end
    for _, c in ipairs(children or {}) do
        c.Parent = o
    end
    if props and props.Parent then o.Parent = props.Parent end
    return o
end

local function corner(parent, r)
    return new("UICorner", { CornerRadius = UDim.new(0, r or 8), Parent = parent })
end

local function stroke(parent, color, thickness, transparency)
    return new("UIStroke", {
        Color = color or Theme.line,
        Thickness = thickness or 1,
        Transparency = transparency or 0,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = parent
    })
end

local function tween(obj, t, props, style)
    local tw = TweenService:Create(obj, TweenInfo.new(t or 0.25, style or Enum.EasingStyle.Quint, Enum.EasingDirection.Out), props)
    tw:Play()
    return tw
end

local function notify(title, text, duration)
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = tostring(title or "Kryvex"),
            Text = tostring(text or ""),
            Duration = duration or 3
        })
    end)
end

-- ===================== UI LIBRARY =====================

local Library = {}
Library.__index = Library

function Library.new()
    local self = setmetatable({}, Library)
    self._flags = {}
    self._byFlag = {}
    self._unloaded = false
    self._visible = true

    local parent = (gethui and gethui()) or CoreGui
    pcall(function()
        local old = parent:FindFirstChild("KryvexUI")
        if old then old:Destroy() end
    end)

    self.gui = new("ScreenGui", {
        Name = "KryvexUI",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 100,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        Parent = parent
    })

    -- Main Window
    self.main = new("Frame", {
        Name = "Main",
        Size = UDim2.fromOffset(W, H),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Theme.bg,
        BorderSizePixel = 0,
        Parent = self.gui
    })
    corner(self.main, 14)
    stroke(self.main, Theme.line, 1.2, 0.3)

    -- Shadow-ish gradient
    local shade = new("Frame", {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = WHITE,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 0,
        Parent = self.main
    })
    corner(shade, 14)

    -- Header
    self.header = new("Frame", {
        Size = UDim2.new(1, 0, 0, 48),
        BackgroundColor3 = Theme.panel,
        BorderSizePixel = 0,
        Parent = self.main
    })
    corner(self.header, 14)
    -- fix bottom corners of header
    new("Frame", {
        Size = UDim2.new(1, 0, 0, 16),
        Position = UDim2.new(0, 0, 1, -16),
        BackgroundColor3 = Theme.panel,
        BorderSizePixel = 0,
        Parent = self.header
    })

    -- Logo / Title
    local logo = new("ImageLabel", {
        Size = UDim2.fromOffset(28, 28),
        Position = UDim2.fromOffset(14, 10),
        BackgroundTransparency = 1,
        Image = LOGO,
        Parent = self.header
    })
    corner(logo, 6)

    new("TextLabel", {
        Size = UDim2.new(0, 200, 1, 0),
        Position = UDim2.fromOffset(50, 0),
        BackgroundTransparency = 1,
        Text = "Kryvex",
        Font = Enum.Font.GothamBlack,
        TextSize = 18,
        TextColor3 = WHITE,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = self.header
    })

    new("TextLabel", {
        Size = UDim2.new(0, 120, 1, 0),
        Position = UDim2.new(1, -130, 0, 0),
        BackgroundTransparency = 1,
        Text = "UI Only",
        Font = Enum.Font.GothamMedium,
        TextSize = 12,
        TextColor3 = Theme.mute,
        TextXAlignment = Enum.TextXAlignment.Right,
        Parent = self.header
    })

    -- Close button
    local closeBtn = new("TextButton", {
        Size = UDim2.fromOffset(28, 28),
        Position = UDim2.new(1, -40, 0, 10),
        BackgroundColor3 = Theme.card,
        Text = "×",
        Font = Enum.Font.GothamBold,
        TextSize = 18,
        TextColor3 = Theme.mute,
        AutoButtonColor = false,
        Parent = self.header
    })
    corner(closeBtn, 8)
    closeBtn.MouseButton1Click:Connect(function()
        self:toggle()
    end)

    -- Tabs bar
    self.tabsBar = new("Frame", {
        Size = UDim2.new(1, -20, 0, 34),
        Position = UDim2.fromOffset(10, 56),
        BackgroundTransparency = 1,
        Parent = self.main
    })
    new("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        Padding = UDim.new(0, 6),
        Parent = self.tabsBar
    })

    -- Content area
    self.content = new("Frame", {
        Size = UDim2.new(1, -20, 1, -106),
        Position = UDim2.fromOffset(10, 96),
        BackgroundTransparency = 1,
        Parent = self.main
    })

    -- Footer
    new("TextLabel", {
        Size = UDim2.new(1, -20, 0, 20),
        Position = UDim2.new(0, 10, 1, -28),
        BackgroundTransparency = 1,
        Text = "Kryvex  •  RightShift to toggle",
        Font = Enum.Font.GothamMedium,
        TextSize = 11,
        TextColor3 = Theme.mute,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = self.main
    })

    self.tabs = {}
    self.activeTab = nil

    -- Dragging
    local dragging, dragStart, startPos
    self.header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = self.main.Position
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            self.main.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)

    -- Toggle key
    UIS.InputBegan:Connect(function(input, gpe)
        if gpe then return end
        if input.KeyCode == TOGGLE_KEY then
            self:toggle()
        end
    end)

    G.Kryvex_UIRef = self
    table.insert(G.Kryvex_UnloadHooks, function() self:unload() end)

    return self
end

function Library:create_tab(name, icon)
    local tabBtn = new("TextButton", {
        Size = UDim2.fromOffset(90, 30),
        BackgroundColor3 = Theme.card,
        Text = name,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextColor3 = Theme.mute,
        AutoButtonColor = false,
        Parent = self.tabsBar
    })
    corner(tabBtn, 8)

    local page = new("ScrollingFrame", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = Theme.line,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Visible = false,
        Parent = self.content
    })
    new("UIListLayout", {
        Padding = UDim.new(0, 10),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = page
    })
    new("UIPadding", {
        PaddingTop = UDim.new(0, 4),
        PaddingBottom = UDim.new(0, 10),
        Parent = page
    })

    local tab = {
        name = name,
        button = tabBtn,
        page = page,
        groups = {}
    }

    tabBtn.MouseButton1Click:Connect(function()
        self:select_tab(tab)
    end)

    table.insert(self.tabs, tab)
    if not self.activeTab then
        self:select_tab(tab)
    end

    function tab:create_group(title, side)
        local groupFrame = new("Frame", {
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = Theme.panel,
            BorderSizePixel = 0,
            LayoutOrder = #self.groups + 1,
            Parent = page
        })
        corner(groupFrame, 10)
        stroke(groupFrame, Theme.line, 1, 0.5)

        new("TextLabel", {
            Size = UDim2.new(1, -20, 0, 28),
            Position = UDim2.fromOffset(12, 6),
            BackgroundTransparency = 1,
            Text = title,
            Font = Enum.Font.GothamBold,
            TextSize = 13,
            TextColor3 = Theme.soft,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = groupFrame
        })

        local content = new("Frame", {
            Size = UDim2.new(1, -16, 0, 0),
            Position = UDim2.fromOffset(8, 36),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            Parent = groupFrame
        })
        new("UIListLayout", {
            Padding = UDim.new(0, 6),
            SortOrder = Enum.SortOrder.LayoutOrder,
            Parent = content
        })
        new("UIPadding", {
            PaddingBottom = UDim.new(0, 10),
            Parent = content
        })

        local group = { frame = groupFrame, content = content }

        function group:create_toggle(flag, opts)
            opts = opts or {}
            local row = new("Frame", {
                Size = UDim2.new(1, 0, 0, 36),
                BackgroundTransparency = 1,
                Parent = content
            })

            new("TextLabel", {
                Size = UDim2.new(1, -60, 1, 0),
                Position = UDim2.fromOffset(6, 0),
                BackgroundTransparency = 1,
                Text = opts.title or flag,
                Font = Enum.Font.GothamMedium,
                TextSize = 13,
                TextColor3 = WHITE,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = row
            })

            if opts.description then
                new("TextLabel", {
                    Size = UDim2.new(1, -60, 0, 14),
                    Position = UDim2.fromOffset(6, 20),
                    BackgroundTransparency = 1,
                    Text = opts.description,
                    Font = Enum.Font.Gotham,
                    TextSize = 11,
                    TextColor3 = Theme.mute,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = row
                })
                row.Size = UDim2.new(1, 0, 0, 48)
            end

            local track = new("Frame", {
                Size = UDim2.fromOffset(40, 20),
                Position = UDim2.new(1, -48, 0.5, -10),
                BackgroundColor3 = Theme.card,
                BorderSizePixel = 0,
                Parent = row
            })
            corner(track, 10)

            local knob = new("Frame", {
                Size = UDim2.fromOffset(16, 16),
                Position = UDim2.fromOffset(2, 2),
                BackgroundColor3 = Theme.mute,
                BorderSizePixel = 0,
                Parent = track
            })
            corner(knob, 8)

            local state = opts.default == true
            local function set(v, silent)
                state = v
                tween(knob, 0.2, {
                    Position = state and UDim2.fromOffset(22, 2) or UDim2.fromOffset(2, 2),
                    BackgroundColor3 = state and Theme.accent or Theme.mute
                })
                tween(track, 0.2, {
                    BackgroundColor3 = state and Theme.accent:Lerp(Theme.card, 0.6) or Theme.card
                })
                if not silent and opts.callback then
                    pcall(opts.callback, state)
                end
            end
            set(state, true)

            local btn = new("TextButton", {
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1,
                Text = "",
                Parent = row
            })
            btn.MouseButton1Click:Connect(function()
                set(not state)
            end)

            local api = {
                get_value = function() return state end,
                set_value = function(_, v) set(v == true) end
            }
            if flag then
                self._flags = self._flags or {}
                -- store on library
            end
            return api
        end

        function group:create_button(flag, opts)
            opts = opts or {}
            local btn = new("TextButton", {
                Size = UDim2.new(1, 0, 0, 34),
                BackgroundColor3 = Theme.card,
                Text = opts.button_text or opts.title or "Button",
                Font = Enum.Font.GothamBold,
                TextSize = 13,
                TextColor3 = WHITE,
                AutoButtonColor = false,
                Parent = content
            })
            corner(btn, 8)
            stroke(btn, Theme.line, 1, 0.4)

            btn.MouseButton1Click:Connect(function()
                if opts.callback then pcall(opts.callback) end
            end)
            return btn
        end

        function group:create_label(flag, opts)
            opts = opts or {}
            local lbl = new("TextLabel", {
                Size = UDim2.new(1, 0, 0, 28),
                BackgroundTransparency = 1,
                Text = opts.text or opts.title or "",
                Font = Enum.Font.GothamMedium,
                TextSize = 12,
                TextColor3 = Theme.mute,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextWrapped = true,
                Parent = content
            })
            return {
                set_text = function(_, t) lbl.Text = tostring(t) end
            }
        end

        table.insert(self.groups, group)
        return group
    end

    return tab
end

function Library:select_tab(tab)
    for _, t in ipairs(self.tabs) do
        t.page.Visible = false
        t.button.BackgroundColor3 = Theme.card
        t.button.TextColor3 = Theme.mute
    end
    tab.page.Visible = true
    tab.button.BackgroundColor3 = Theme.accent
    tab.button.TextColor3 = WHITE
    self.activeTab = tab
end

function Library:toggle()
    self._visible = not self._visible
    self.main.Visible = self._visible
end

function Library:notify(opts)
    opts = opts or {}
    notify(opts.title or "Kryvex", opts.text or "", opts.duration or 3)
end

function Library:unload()
    if self._unloaded then return end
    self._unloaded = true
    pcall(function() self.gui:Destroy() end)
    if G.Kryvex_UIRef == self then
        G.Kryvex_UIRef = nil
    end
end

function Library:link() end -- stub
function Library:rebalance() end -- stub

-- ===================== BUILD UI =====================

local UI = Library.new()

local MainTab = UI:create_tab("Main")
local VisualTab = UI:create_tab("Visual")
local PlayerTab = UI:create_tab("Player")
local WorldTab = UI:create_tab("World")
local ConfigTab = UI:create_tab("Config")

-- Main
do
    local g = MainTab:create_group("Welcome")
    g:create_label(nil, {
        text = "Kryvex UI Only build.\nTüm özellikler (Auto Parry, ESP, Movement vb.) kaldırıldı.\nSadece arayüz kaldı."
    })
    g:create_button(nil, {
        button_text = "Discord",
        callback = function()
            local fn = setclipboard or toclipboard
            if fn then
                pcall(fn, "discord.gg/virexs")
                UI:notify({ title = "Kryvex", text = "Link kopyalandı", duration = 2 })
            end
        end
    })
end

-- Visual
do
    local g = VisualTab:create_group("Visuals")
    g:create_toggle("Kryvex_Example", {
        title = "Example Toggle",
        description = "Bu sadece örnek bir toggle",
        default = false,
        callback = function(v)
            UI:notify({ title = "Kryvex", text = "Toggle: " .. tostring(v), duration = 2 })
        end
    })
end

-- Player
do
    local g = PlayerTab:create_group("Player")
    g:create_label(nil, { text = "Player özellikleri kaldırıldı." })
end

-- World
do
    local g = WorldTab:create_group("World")
    g:create_label(nil, { text = "World özellikleri kaldırıldı." })
end

-- Config
do
    local g = ConfigTab:create_group("Interface")
    g:create_button(nil, {
        button_text = "Unload Kryvex",
        callback = function()
            UI:unload()
            notify("Kryvex", "UI kapatıldı", 2)
        end
    })
    g:create_label(nil, {
        text = "RightShift = UI aç/kapa"
    })
end

G.Kryvex_Loaded = true
print("[Kryvex] UI Only yüklendi. RightShift ile aç/kapa.")
UI:notify({ title = "Kryvex", text = "UI Only yüklendi", duration = 3 })
