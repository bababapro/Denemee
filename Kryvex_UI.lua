--[[
    Kryvex UI
    Original VIREX-style + intro + red wind text sweep
    RightShift = toggle
]]

pcall(function()
    local old = getgenv().Kryvex_UIRef
    if old and type(old.unload) == "function" and not old._unloaded then
        pcall(function() old:unload() end)
        task.wait(0.4)
    end
    for _, f in ipairs(getgenv().Kryvex_UnloadHooks or {}) do pcall(f) end
    getgenv().Kryvex_UnloadHooks = {}
end)

local G = getgenv()
G.Kryvex_UnloadHooks = G.Kryvex_UnloadHooks or {}

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local LP = Players.LocalPlayer

local TOGGLE_KEY = Enum.KeyCode.RightShift
local W, H = 780, 480

local Theme = {
    bg       = Color3.fromRGB(12, 12, 14),
    panel    = Color3.fromRGB(18, 18, 21),
    sidebar  = Color3.fromRGB(14, 14, 16),
    card     = Color3.fromRGB(24, 24, 28),
    line     = Color3.fromRGB(40, 40, 46),
    accent   = Color3.fromRGB(230, 45, 55),
    accent2  = Color3.fromRGB(255, 70, 80),
    text     = Color3.fromRGB(245, 245, 248),
    mute     = Color3.fromRGB(140, 140, 150),
    soft     = Color3.fromRGB(200, 200, 208),
    track    = Color3.fromRGB(45, 45, 52),
}

local function new(class, props, kids)
    local o = Instance.new(class)
    for k, v in pairs(props or {}) do
        if k ~= "Parent" then o[k] = v end
    end
    for _, c in ipairs(kids or {}) do c.Parent = o end
    if props and props.Parent then o.Parent = props.Parent end
    return o
end

local function corner(p, r)
    return new("UICorner", { CornerRadius = UDim.new(0, r or 8), Parent = p })
end

local function stroke(p, c, t, tr)
    return new("UIStroke", {
        Color = c or Theme.line,
        Thickness = t or 1,
        Transparency = tr or 0,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = p
    })
end

local function pad(p, t, b, l, r)
    return new("UIPadding", {
        PaddingTop = UDim.new(0, t or 0),
        PaddingBottom = UDim.new(0, b or 0),
        PaddingLeft = UDim.new(0, l or 0),
        PaddingRight = UDim.new(0, r or 0),
        Parent = p
    })
end

local function tween(o, t, props, style, dir)
    local tw = TweenService:Create(o, TweenInfo.new(t or 0.2, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props)
    tw:Play()
    return tw
end

local function notify(title, text, dur)
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = tostring(title or "Kryvex"),
            Text = tostring(text or ""),
            Duration = dur or 3
        })
    end)
end

-- ===================== RED WIND TEXT SWEEP =====================
local WindTexts = {}

local function applyWindSweep(label, baseColor)
    if not label or not label.Parent then return end
    baseColor = baseColor or Theme.text
    label.TextColor3 = baseColor
    table.insert(WindTexts, { label = label, base = baseColor })
end

local function startWindLoop()
    task.spawn(function()
        while true do
            task.wait(5)
            for _, entry in ipairs(WindTexts) do
                local lbl = entry.label
                if lbl and lbl.Parent then
                    pcall(function()
                        tween(lbl, 0.35, { TextColor3 = Theme.accent2 }, Enum.EasingStyle.Quad)
                        task.delay(0.4, function()
                            if lbl and lbl.Parent then
                                tween(lbl, 0.55, { TextColor3 = entry.base }, Enum.EasingStyle.Quad)
                            end
                        end)
                    end)
                end
            end
        end
    end)
end

-- ===================== INTRO SPLASH =====================
local function playIntro(parentGui, onDone)
    local splash = new("Frame", {
        Name = "KryvexIntro",
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(6, 6, 8),
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        ZIndex = 200,
        Parent = parentGui
    })

    local title = new("TextLabel", {
        Size = UDim2.new(1, 0, 0, 80),
        Position = UDim2.new(0.5, 0, 0.42, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        Text = "KRYVEX",
        Font = Enum.Font.GothamBlack,
        TextSize = 64,
        TextColor3 = Theme.text,
        TextTransparency = 1,
        TextStrokeTransparency = 1,
        TextStrokeColor3 = Theme.accent,
        ZIndex = 201,
        Parent = splash
    })

    local sub = new("TextLabel", {
        Size = UDim2.new(1, 0, 0, 24),
        Position = UDim2.new(0.5, 0, 0.42, 48),
        AnchorPoint = Vector2.new(0.5, 0),
        BackgroundTransparency = 1,
        Text = "for Blade Ball",
        Font = Enum.Font.GothamMedium,
        TextSize = 16,
        TextColor3 = Theme.mute,
        TextTransparency = 1,
        ZIndex = 201,
        Parent = splash
    })

    local line = new("Frame", {
        Size = UDim2.new(0, 0, 0, 3),
        Position = UDim2.new(0.5, 0, 0.42, 42),
        AnchorPoint = Vector2.new(0.5, 0),
        BackgroundColor3 = Theme.accent,
        BorderSizePixel = 0,
        ZIndex = 201,
        Parent = splash
    })
    corner(line, 2)

    tween(title, 1.1, { TextTransparency = 0 }, Enum.EasingStyle.Quad)
    tween(sub, 1.3, { TextTransparency = 0.15 }, Enum.EasingStyle.Quad)
    tween(line, 0.9, { Size = UDim2.new(0, 180, 0, 3) }, Enum.EasingStyle.Quint)

    local introAlive = true
    task.spawn(function()
        while introAlive and splash.Parent do
            task.wait(1.15)
            if not introAlive then break end
            pcall(function()
                tween(title, 0.3, { TextColor3 = Theme.accent2 }, Enum.EasingStyle.Quad)
                task.delay(0.35, function()
                    if title and title.Parent then
                        tween(title, 0.5, { TextColor3 = Theme.text }, Enum.EasingStyle.Quad)
                    end
                end)
            end)
        end
    end)

    -- 5 saniye Kryvex yazısı
    task.wait(5)
    -- +1 saniye daha sonra fade
    task.wait(1)

    introAlive = false
    tween(title, 0.7, { TextTransparency = 1 }, Enum.EasingStyle.Quad)
    tween(sub, 0.7, { TextTransparency = 1 }, Enum.EasingStyle.Quad)
    tween(line, 0.6, { Size = UDim2.new(0, 0, 0, 3), BackgroundTransparency = 1 })
    tween(splash, 0.8, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quad)

    task.wait(0.85)
    pcall(function() splash:Destroy() end)
    if onDone then onDone() end
end

-- ===================== LIBRARY =====================
local Lib = {}
Lib.__index = Lib

function Lib.new()
    local self = setmetatable({}, Lib)
    self._unloaded = false
    self._visible = true
    self.pages = {}
    self.active = nil
    self._flags = {}

    local parent = (gethui and gethui()) or CoreGui
    pcall(function()
        local old = parent:FindFirstChild("KryvexUI")
        if old then old:Destroy() end
    end)

    self.gui = new("ScreenGui", {
        Name = "KryvexUI",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 120,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        Parent = parent
    })

    self.main = new("Frame", {
        Name = "Main",
        Size = UDim2.fromOffset(W, H),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Theme.bg,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Visible = false,
        Parent = self.gui
    })
    corner(self.main, 12)
    stroke(self.main, Color3.fromRGB(50, 50, 58), 1.2, 0.25)

    self.sidebar = new("Frame", {
        Size = UDim2.new(0, 168, 1, 0),
        BackgroundColor3 = Theme.sidebar,
        BorderSizePixel = 0,
        Parent = self.main
    })
    new("Frame", {
        Size = UDim2.new(0, 1, 1, 0),
        Position = UDim2.new(1, -1, 0, 0),
        BackgroundColor3 = Theme.line,
        BorderSizePixel = 0,
        Parent = self.sidebar
    })

    local logoBox = new("Frame", {
        Size = UDim2.new(1, 0, 0, 78),
        BackgroundTransparency = 1,
        Parent = self.sidebar
    })

    local logoTitle = new("TextLabel", {
        Size = UDim2.new(1, -16, 0, 36),
        Position = UDim2.fromOffset(12, 18),
        BackgroundTransparency = 1,
        Text = "KRYVEX",
        Font = Enum.Font.GothamBlack,
        TextSize = 26,
        TextColor3 = Theme.text,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = logoBox
    })
    applyWindSweep(logoTitle, Theme.text)

    new("TextLabel", {
        Size = UDim2.new(1, -16, 0, 14),
        Position = UDim2.fromOffset(12, 52),
        BackgroundTransparency = 1,
        Text = "for Blade Ball",
        Font = Enum.Font.GothamMedium,
        TextSize = 11,
        TextColor3 = Theme.mute,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = logoBox
    })

    self.nav = new("ScrollingFrame", {
        Size = UDim2.new(1, 0, 1, -100),
        Position = UDim2.fromOffset(0, 82),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = Theme.line,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Parent = self.sidebar
    })
    new("UIListLayout", {
        Padding = UDim.new(0, 2),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = self.nav
    })
    pad(self.nav, 4, 12, 8, 8)

    self.contentHost = new("Frame", {
        Size = UDim2.new(1, -168, 1, 0),
        Position = UDim2.fromOffset(168, 0),
        BackgroundColor3 = Theme.bg,
        BorderSizePixel = 0,
        Parent = self.main
    })

    self.topbar = new("Frame", {
        Size = UDim2.new(1, 0, 0, 46),
        BackgroundColor3 = Theme.panel,
        BorderSizePixel = 0,
        Parent = self.contentHost
    })
    new("Frame", {
        Size = UDim2.new(1, 0, 0, 1),
        Position = UDim2.new(0, 0, 1, -1),
        BackgroundColor3 = Theme.line,
        BorderSizePixel = 0,
        Parent = self.topbar
    })

    self.pageTitle = new("TextLabel", {
        Size = UDim2.new(0, 200, 1, 0),
        Position = UDim2.fromOffset(18, 0),
        BackgroundTransparency = 1,
        Text = "Combat",
        Font = Enum.Font.GothamBold,
        TextSize = 16,
        TextColor3 = Theme.text,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = self.topbar
    })
    applyWindSweep(self.pageTitle, Theme.text)

    local searchBox = new("Frame", {
        Size = UDim2.fromOffset(160, 28),
        Position = UDim2.new(1, -210, 0.5, -14),
        BackgroundColor3 = Theme.card,
        BorderSizePixel = 0,
        Parent = self.topbar
    })
    corner(searchBox, 8)
    stroke(searchBox, Theme.line, 1, 0.3)
    new("TextLabel", {
        Size = UDim2.new(1, -12, 1, 0),
        Position = UDim2.fromOffset(10, 0),
        BackgroundTransparency = 1,
        Text = "Search...",
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextColor3 = Theme.mute,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = searchBox
    })

    local closeBtn = new("TextButton", {
        Size = UDim2.fromOffset(28, 28),
        Position = UDim2.new(1, -40, 0.5, -14),
        BackgroundColor3 = Theme.card,
        Text = "×",
        Font = Enum.Font.GothamBold,
        TextSize = 18,
        TextColor3 = Theme.mute,
        AutoButtonColor = false,
        Parent = self.topbar
    })
    corner(closeBtn, 8)
    closeBtn.MouseButton1Click:Connect(function() self:toggle() end)

    self.pagesFrame = new("Frame", {
        Size = UDim2.new(1, 0, 1, -46),
        Position = UDim2.fromOffset(0, 46),
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        Parent = self.contentHost
    })

    local footer = new("TextLabel", {
        Size = UDim2.new(1, -20, 0, 16),
        Position = UDim2.new(0, 10, 1, -22),
        BackgroundTransparency = 1,
        Text = "Kryvex  •  UI Only",
        Font = Enum.Font.GothamMedium,
        TextSize = 10,
        TextColor3 = Theme.mute,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 5,
        Parent = self.main
    })
    applyWindSweep(footer, Theme.mute)

    local dragging, start, origin
    local function beginDrag(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging, start, origin = true, i.Position, self.main.Position
        end
    end
    self.topbar.InputBegan:Connect(beginDrag)
    self.sidebar.InputBegan:Connect(beginDrag)
    UIS.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            local d = i.Position - start
            self.main.Position = UDim2.new(origin.X.Scale, origin.X.Offset + d.X, origin.Y.Scale, origin.Y.Offset + d.Y)
        end
    end)
    UIS.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)

    UIS.InputBegan:Connect(function(i, gpe)
        if gpe then return end
        if i.KeyCode == TOGGLE_KEY then self:toggle() end
    end)

    G.Kryvex_UIRef = self
    table.insert(G.Kryvex_UnloadHooks, function() self:unload() end)

    task.spawn(function()
        playIntro(self.gui, function()
            self.main.Visible = true
            self.main.BackgroundTransparency = 1
            tween(self.main, 0.55, { BackgroundTransparency = 0 }, Enum.EasingStyle.Quad)
            startWindLoop()
        end)
    end)

    return self
end

function Lib:create_page(name, icon)
    local order = #self.pages + 1
    local btn = new("TextButton", {
        Size = UDim2.new(1, 0, 0, 34),
        BackgroundColor3 = Theme.sidebar,
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
        LayoutOrder = order,
        Parent = self.nav
    })
    corner(btn, 8)

    local accentBar = new("Frame", {
        Size = UDim2.new(0, 3, 0, 18),
        Position = UDim2.new(0, 0, 0.5, -9),
        BackgroundColor3 = Theme.accent,
        BorderSizePixel = 0,
        Visible = false,
        Parent = btn
    })
    corner(accentBar, 2)

    local label = new("TextLabel", {
        Size = UDim2.new(1, -20, 1, 0),
        Position = UDim2.fromOffset(16, 0),
        BackgroundTransparency = 1,
        Text = name,
        Font = Enum.Font.GothamMedium,
        TextSize = 13,
        TextColor3 = Theme.mute,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = btn
    })

    local page = new("ScrollingFrame", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = Theme.line,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Visible = false,
        Parent = self.pagesFrame
    })
    pad(page, 12, 28, 14, 14)

    local grid = new("Frame", {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        Parent = page
    })
    new("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        VerticalAlignment = Enum.VerticalAlignment.Top,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 12),
        Parent = grid
    })

    local colL = new("Frame", {
        Size = UDim2.new(0.5, -6, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Parent = grid
    })
    new("UIListLayout", { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder, Parent = colL })

    local colR = new("Frame", {
        Size = UDim2.new(0.5, -6, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Parent = grid
    })
    new("UIListLayout", { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder, Parent = colR })

    local pageObj = {
        name = name,
        btn = btn,
        accent = accentBar,
        label = label,
        page = page,
        colL = colL,
        colR = colR,
        groups = {}
    }

    btn.MouseButton1Click:Connect(function()
        self:select(pageObj)
    end)

    table.insert(self.pages, pageObj)
    if not self.active then self:select(pageObj) end

    function pageObj:create_group(title, side)
        local parentCol = (side == "right") and colR or colL
        local card = new("Frame", {
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = Theme.panel,
            BorderSizePixel = 0,
            LayoutOrder = #self.groups + 1,
            Parent = parentCol
        })
        corner(card, 10)
        stroke(card, Theme.line, 1, 0.45)

        local head = new("Frame", {
            Size = UDim2.new(1, 0, 0, 34),
            BackgroundTransparency = 1,
            Parent = card
        })
        local headLbl = new("TextLabel", {
            Size = UDim2.new(1, -16, 1, 0),
            Position = UDim2.fromOffset(12, 0),
            BackgroundTransparency = 1,
            Text = title,
            Font = Enum.Font.GothamBold,
            TextSize = 13,
            TextColor3 = Theme.text,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = head
        })
        applyWindSweep(headLbl, Theme.text)

        local body = new("Frame", {
            Size = UDim2.new(1, -16, 0, 0),
            Position = UDim2.fromOffset(8, 34),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            Parent = card
        })
        new("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, Parent = body })
        pad(body, 0, 10, 0, 0)

        local group = { card = card, body = body }

        function group:create_toggle(flag, opts)
            opts = opts or {}
            local row = new("Frame", {
                Size = UDim2.new(1, 0, 0, 32),
                BackgroundTransparency = 1,
                Parent = body
            })
            new("TextLabel", {
                Size = UDim2.new(1, -54, 1, 0),
                Position = UDim2.fromOffset(6, 0),
                BackgroundTransparency = 1,
                Text = opts.title or flag or "Toggle",
                Font = Enum.Font.GothamMedium,
                TextSize = 12,
                TextColor3 = Theme.soft,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = row
            })
            local track = new("Frame", {
                Size = UDim2.fromOffset(36, 18),
                Position = UDim2.new(1, -42, 0.5, -9),
                BackgroundColor3 = Theme.track,
                BorderSizePixel = 0,
                Parent = row
            })
            corner(track, 9)
            local knob = new("Frame", {
                Size = UDim2.fromOffset(14, 14),
                Position = UDim2.fromOffset(2, 2),
                BackgroundColor3 = Color3.fromRGB(180, 180, 190),
                BorderSizePixel = 0,
                Parent = track
            })
            corner(knob, 7)
            local state = opts.default == true
            local function apply(v, silent)
                state = v
                tween(knob, 0.18, {
                    Position = state and UDim2.fromOffset(20, 2) or UDim2.fromOffset(2, 2),
                    BackgroundColor3 = state and Theme.text or Color3.fromRGB(180, 180, 190)
                })
                tween(track, 0.18, { BackgroundColor3 = state and Theme.accent or Theme.track })
                if not silent and opts.callback then pcall(opts.callback, state) end
            end
            apply(state, true)
            local hit = new("TextButton", {
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1,
                Text = "",
                Parent = row
            })
            hit.MouseButton1Click:Connect(function() apply(not state) end)
            return {
                get_value = function() return state end,
                set_value = function(_, v) apply(v == true) end
            }
        end

        function group:create_slider(flag, opts)
            opts = opts or {}
            local min, max = opts.minimum or 0, opts.maximum or 100
            local val = opts.default or min
            local row = new("Frame", {
                Size = UDim2.new(1, 0, 0, 42),
                BackgroundTransparency = 1,
                Parent = body
            })
            new("TextLabel", {
                Size = UDim2.new(0.6, 0, 0, 16),
                Position = UDim2.fromOffset(6, 2),
                BackgroundTransparency = 1,
                Text = opts.title or "Slider",
                Font = Enum.Font.GothamMedium,
                TextSize = 12,
                TextColor3 = Theme.soft,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = row
            })
            local valLbl = new("TextLabel", {
                Size = UDim2.new(0.35, 0, 0, 16),
                Position = UDim2.new(0.6, 0, 0, 2),
                BackgroundTransparency = 1,
                Text = tostring(val),
                Font = Enum.Font.GothamBold,
                TextSize = 12,
                TextColor3 = Theme.accent2,
                TextXAlignment = Enum.TextXAlignment.Right,
                Parent = row
            })
            local barBg = new("Frame", {
                Size = UDim2.new(1, -12, 0, 6),
                Position = UDim2.fromOffset(6, 28),
                BackgroundColor3 = Theme.track,
                BorderSizePixel = 0,
                Parent = row
            })
            corner(barBg, 3)
            local fill = new("Frame", {
                Size = UDim2.new(math.clamp((val - min) / (max - min), 0, 1), 0, 1, 0),
                BackgroundColor3 = Theme.accent,
                BorderSizePixel = 0,
                Parent = barBg
            })
            corner(fill, 3)
            local function set(v, silent)
                val = math.clamp(math.floor(v + 0.5), min, max)
                fill.Size = UDim2.new((val - min) / (max - min), 0, 1, 0)
                valLbl.Text = tostring(val)
                if not silent and opts.callback then pcall(opts.callback, val) end
            end
            local dragging = false
            barBg.InputBegan:Connect(function(i)
                if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                    dragging = true
                    local rel = math.clamp((i.Position.X - barBg.AbsolutePosition.X) / barBg.AbsoluteSize.X, 0, 1)
                    set(min + rel * (max - min))
                end
            end)
            UIS.InputChanged:Connect(function(i)
                if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
                    local rel = math.clamp((i.Position.X - barBg.AbsolutePosition.X) / barBg.AbsoluteSize.X, 0, 1)
                    set(min + rel * (max - min))
                end
            end)
            UIS.InputEnded:Connect(function(i)
                if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                    dragging = false
                end
            end)
            return {
                get_value = function() return val end,
                set_value = function(_, v) set(v) end
            }
        end

        function group:create_button(flag, opts)
            opts = opts or {}
            local btn = new("TextButton", {
                Size = UDim2.new(1, 0, 0, 30),
                BackgroundColor3 = Theme.card,
                Text = opts.button_text or opts.title or "Button",
                Font = Enum.Font.GothamBold,
                TextSize = 12,
                TextColor3 = Theme.text,
                AutoButtonColor = false,
                Parent = body
            })
            corner(btn, 7)
            stroke(btn, Theme.accent, 1, 0.35)
            btn.MouseButton1Click:Connect(function()
                if opts.callback then pcall(opts.callback) end
            end)
            return btn
        end

        function group:create_label(flag, opts)
            opts = opts or {}
            local lbl = new("TextLabel", {
                Size = UDim2.new(1, 0, 0, 22),
                BackgroundTransparency = 1,
                Text = opts.text or opts.title or "",
                Font = Enum.Font.Gotham,
                TextSize = 11,
                TextColor3 = Theme.mute,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextWrapped = true,
                Parent = body
            })
            return { set_text = function(_, t) lbl.Text = tostring(t) end }
        end

        function group:create_dropdown(flag, opts)
            opts = opts or {}
            local options = opts.options or { "Option 1" }
            local current = opts.default or options[1]
            local row = new("Frame", {
                Size = UDim2.new(1, 0, 0, 32),
                BackgroundTransparency = 1,
                Parent = body
            })
            new("TextLabel", {
                Size = UDim2.new(0.45, 0, 1, 0),
                Position = UDim2.fromOffset(6, 0),
                BackgroundTransparency = 1,
                Text = opts.title or "Dropdown",
                Font = Enum.Font.GothamMedium,
                TextSize = 12,
                TextColor3 = Theme.soft,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = row
            })
            local box = new("TextButton", {
                Size = UDim2.new(0.5, -6, 0, 24),
                Position = UDim2.new(0.5, 0, 0.5, -12),
                BackgroundColor3 = Theme.card,
                Text = "  " .. tostring(current) .. "  ▼",
                Font = Enum.Font.Gotham,
                TextSize = 11,
                TextColor3 = Theme.soft,
                TextXAlignment = Enum.TextXAlignment.Left,
                AutoButtonColor = false,
                Parent = row
            })
            corner(box, 6)
            stroke(box, Theme.line, 1, 0.4)
            local idx = 1
            for i, o in ipairs(options) do
                if o == current then idx = i break end
            end
            box.MouseButton1Click:Connect(function()
                idx = idx % #options + 1
                current = options[idx]
                box.Text = "  " .. tostring(current) .. "  ▼"
                if opts.callback then pcall(opts.callback, current) end
            end)
            return {
                get_value = function() return current end,
                set_value = function(_, v)
                    current = v
                    box.Text = "  " .. tostring(current) .. "  ▼"
                end
            }
        end

        table.insert(self.groups, group)
        return group
    end

    return pageObj
end

function Lib:select(pageObj)
    for _, p in ipairs(self.pages) do
        p.page.Visible = false
        p.accent.Visible = false
        p.label.TextColor3 = Theme.mute
        p.btn.BackgroundTransparency = 1
    end
    pageObj.page.Visible = true
    pageObj.accent.Visible = true
    pageObj.label.TextColor3 = Theme.text
    pageObj.btn.BackgroundTransparency = 0.7
    pageObj.btn.BackgroundColor3 = Theme.card
    self.pageTitle.Text = pageObj.name
    self.active = pageObj
end

function Lib:toggle()
    self._visible = not self._visible
    self.main.Visible = self._visible
end

function Lib:notify(opts)
    opts = opts or {}
    notify(opts.title or "Kryvex", opts.text or "", opts.duration or 3)
end

function Lib:unload()
    if self._unloaded then return end
    self._unloaded = true
    pcall(function() self.gui:Destroy() end)
    if G.Kryvex_UIRef == self then G.Kryvex_UIRef = nil end
end

function Lib:link() end
function Lib:rebalance() end

-- ===================== BUILD =====================
local UI = Lib.new()

local MainPage      = UI:create_page("Main")
local CombatPage    = UI:create_page("Combat")
local PlayerPage    = UI:create_page("Player")
local VisualPage    = UI:create_page("Visual")
local CosmeticsPage = UI:create_page("Cosmetics")
local SongsPage     = UI:create_page("Songs")
local WorldPage     = UI:create_page("World")
local ConfigPage    = UI:create_page("Config")

do
    local g = CombatPage:create_group("Auto Parry", "left")
    g:create_toggle(nil, { title = "Auto Parry", default = true })
    g:create_dropdown(nil, { title = "Parry Mode", options = { "Remote", "Legacy", "Hybrid" }, default = "Remote" })
    g:create_slider(nil, { title = "Accuracy", minimum = 1, maximum = 100, default = 72 })
    g:create_slider(nil, { title = "Parry Range", minimum = 0, maximum = 50, default = 0 })
    g:create_toggle(nil, { title = "Lag Protection", default = true })
    g:create_toggle(nil, { title = "Auto Ability", default = true })
    g:create_dropdown(nil, { title = "Spam Style", options = { "Best", "Fast", "Safe" }, default = "Best" })
    g:create_dropdown(nil, { title = "Clashing Threshold", options = { "1", "2", "3" }, default = "1" })
    g:create_toggle(nil, { title = "Spam Fallback", default = false })
    g:create_slider(nil, { title = "Fallback Speed", minimum = 50, maximum = 400, default = 280 })
    g:create_button(nil, { button_text = "Reset to default" })
    g:create_toggle(nil, { title = "Cooldown Protection", default = false })
    g:create_toggle(nil, { title = "Phantom Protection", default = false })
    g:create_toggle(nil, { title = "AP Notification", default = false })
    g:create_button(nil, { button_text = "Best Settings" })
    g:create_toggle(nil, { title = "Separate Them", default = false })
    g:create_button(nil, { button_text = "AUTO PARRY SETTINGS" })

    local g2 = CombatPage:create_group("Protection", "right")
    g2:create_toggle(nil, { title = "Dribble Preclick", default = false })
    g2:create_toggle(nil, { title = "Anti Double Jump", default = false })
    g2:create_toggle(nil, { title = "Curve Hotkeys", default = false })

    local g3 = CombatPage:create_group("Keyboard", "right")
    g3:create_toggle(nil, { title = "Spam Button", default = false })
    g3:create_dropdown(nil, { title = "Spam Mode", options = { "Remote", "Legacy" }, default = "Remote" })
    g3:create_toggle(nil, { title = "Animation Fix", default = false })
    g3:create_dropdown(nil, { title = "Spam Key", options = { "None", "Q", "E", "F", "R" }, default = "None" })
    g3:create_toggle(nil, { title = "Super Spam Button", default = false })
    g3:create_dropdown(nil, { title = "Super Spam Key", options = { "None", "Q", "E", "F" }, default = "None" })

    local g4 = CombatPage:create_group("Curve UI", "right")
    g4:create_toggle(nil, { title = "Curve UI", default = true })
    g4:create_toggle(nil, { title = "Random Curve", default = false })

    local g5 = CombatPage:create_group("Triggerbot", "right")
    g5:create_toggle(nil, { title = "Triggerbot", default = false })

    local g6 = CombatPage:create_group("Detection", "left")
    g6:create_label(nil, { text = "Detection options removed (UI Only)." })
end

do
    local g = MainPage:create_group("Welcome", "left")
    g:create_label(nil, {
        text = "Kryvex UI Only\nTüm hile özellikleri kaldırıldı.\nSadece arayüz aktif."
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

do
    PlayerPage:create_group("Player", "left"):create_label(nil, { text = "Player özellikleri kaldırıldı." })
    VisualPage:create_group("Visuals", "left"):create_toggle(nil, { title = "Example Toggle", default = false })
    CosmeticsPage:create_group("Cosmetics", "left"):create_label(nil, { text = "Cosmetics kaldırıldı." })
    SongsPage:create_group("Songs", "left"):create_label(nil, { text = "Songs kaldırıldı." })
    WorldPage:create_group("World", "left"):create_label(nil, { text = "World özellikleri kaldırıldı." })
end

do
    local g = ConfigPage:create_group("Interface", "left")
    g:create_button(nil, {
        button_text = "Unload Kryvex",
        callback = function()
            UI:unload()
            notify("Kryvex", "UI kapatıldı", 2)
        end
    })
    g:create_label(nil, { text = "RightShift = UI aç / kapa" })
end

UI:select(CombatPage)
G.Kryvex_Loaded = true
print("[Kryvex] Intro başlıyor...")
