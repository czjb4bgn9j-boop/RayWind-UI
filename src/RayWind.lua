--[[
    RayWind UI
    Lightweight Roblox Luau UI framework.
    API: CreateWindow, CreateTab, CreateSection, CreateButton,
         CreateToggle, CreateSlider, CreateDropdown, CreateInput,
         Notify, SetTheme, Destroy.
]]

local RayWind = {}
RayWind.__index = RayWind

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")

local DEFAULTS = {
    Background = Color3.fromRGB(18, 20, 28),
    Surface = Color3.fromRGB(27, 30, 41),
    SurfaceAlt = Color3.fromRGB(35, 39, 52),
    Accent = Color3.fromRGB(74, 144, 255),
    Text = Color3.fromRGB(242, 245, 255),
    Muted = Color3.fromRGB(155, 163, 180),
    Border = Color3.fromRGB(55, 61, 78),
    Font = Enum.Font.Gotham,
}

local function make(className, props, parent)
    local obj = Instance.new(className)
    for k, v in pairs(props or {}) do obj[k] = v end
    obj.Parent = parent
    return obj
end

local function corner(parent, radius)
    make("UICorner", {CornerRadius = UDim.new(0, radius or 8)}, parent)
end

local function stroke(parent, color)
    make("UIStroke", {Color = color, Transparency = 0.35, Thickness = 1}, parent)
end

local function tween(obj, props, duration)
    TweenService:Create(obj, TweenInfo.new(duration or 0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
end

local function label(parent, text, size, color, font)
    return make("TextLabel", {
        BackgroundTransparency = 1, Text = text or "", TextSize = size or 13,
        TextColor3 = color, Font = font or DEFAULTS.Font,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        Size = UDim2.new(1, 0, 0, 22),
    }, parent)
end

function RayWind:Notify(data)
    data = data or {}
    local holder = self.NotificationHolder
    if not holder then return end
    local card = make("Frame", {
        BackgroundColor3 = self.Theme.Surface, Size = UDim2.new(1, 0, 0, 66),
        BackgroundTransparency = 0, BorderSizePixel = 0,
    }, holder)
    corner(card, 9); stroke(card, self.Theme.Border)
    local title = label(card, data.Title or "RayWind", 14, self.Theme.Text)
    title.Position = UDim2.fromOffset(12, 7); title.Size = UDim2.new(1, -24, 0, 21)
    local body = label(card, data.Content or "", 12, self.Theme.Muted)
    body.Position = UDim2.fromOffset(12, 31); body.Size = UDim2.new(1, -24, 0, 24)
    card.BackgroundTransparency = 1
    tween(card, {BackgroundTransparency = 0}, 0.2)
    task.delay(tonumber(data.Duration) or 3, function()
        if card.Parent then
            tween(card, {BackgroundTransparency = 1}, 0.2)
            task.wait(0.22)
            card:Destroy()
        end
    end)
end

function RayWind:SetTheme(theme)
    for key, value in pairs(theme or {}) do
        if self.Theme[key] ~= nil then self.Theme[key] = value end
    end
    self:Notify({Title = "RayWind", Content = "Theme updated"})
end

function RayWind:CreateWindow(options)
    options = options or {}
    self.Theme = table.clone(DEFAULTS)
    for key, value in pairs(options.Theme or {}) do
        if self.Theme[key] ~= nil then self.Theme[key] = value end
    end

    local player = Players.LocalPlayer
    local parent = options.Parent
    if not parent then
        local ok, gui = pcall(function() return gethui and gethui() end)
        parent = ok and gui or CoreGui
    end

    local screen = make("ScreenGui", {
        Name = "RayWind_" .. tostring(math.random(1000, 999999)),
        ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }, parent)
    self.Screen = screen
    self.Tabs = {}
    self.ActiveTab = nil

    local main = make("Frame", {
        Name = "Main", Size = options.Size or UDim2.fromOffset(600, 420),
        Position = UDim2.new(0.5, -300, 0.5, -210),
        BackgroundColor3 = self.Theme.Background, BorderSizePixel = 0,
    }, screen)
    corner(main, 12); stroke(main, self.Theme.Border)
    self.Main = main

    local top = make("Frame", {
        Size = UDim2.new(1, 0, 0, 54), BackgroundColor3 = self.Theme.Surface,
        BorderSizePixel = 0,
    }, main)
    corner(top, 12)
    local cover = make("Frame", {
        Position = UDim2.new(0, 0, 1, -12), Size = UDim2.new(1, 0, 0, 12),
        BackgroundColor3 = self.Theme.Surface, BorderSizePixel = 0,
    }, top)
    local title = label(top, options.Title or "RayWind", 17, self.Theme.Text, Enum.Font.GothamBold)
    title.Position = UDim2.fromOffset(16, 7); title.Size = UDim2.new(1, -130, 0, 24)
    local subtitle = label(top, options.Subtitle or "UI Library", 11, self.Theme.Muted)
    subtitle.Position = UDim2.fromOffset(17, 30); subtitle.Size = UDim2.new(1, -130, 0, 17)

    local close = make("TextButton", {
        Text = "×", TextSize = 23, Font = self.Theme.Font, TextColor3 = self.Theme.Muted,
        BackgroundTransparency = 1, Size = UDim2.fromOffset(38, 38),
        Position = UDim2.new(1, -45, 0, 8),
    }, top)
    close.MouseButton1Click:Connect(function() self:Destroy() end)

    local sidebar = make("ScrollingFrame", {
        Position = UDim2.fromOffset(10, 65), Size = UDim2.new(0, 150, 1, -76),
        BackgroundColor3 = self.Theme.Surface, BorderSizePixel = 0,
        ScrollBarThickness = 3, ScrollBarImageColor3 = self.Theme.Accent,
        CanvasSize = UDim2.new(),
    }, main)
    corner(sidebar, 9)
    local sideLayout = make("UIListLayout", {Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder}, sidebar)
    make("UIPadding", {PaddingTop = UDim.new(0, 8), PaddingLeft = UDim.new(0, 7), PaddingRight = UDim.new(0, 7)}, sidebar)
    sideLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        sidebar.CanvasSize = UDim2.fromOffset(0, sideLayout.AbsoluteContentSize.Y + 16)
    end)

    local content = make("Frame", {
        Position = UDim2.fromOffset(170, 65), Size = UDim2.new(1, -180, 1, -76),
        BackgroundTransparency = 1,
    }, main)
    self.Content = content

    self.NotificationHolder = make("Frame", {
        BackgroundTransparency = 1, Size = UDim2.fromOffset(260, 220),
        Position = UDim2.new(1, -270, 0, 10),
    }, screen)
    make("UIListLayout", {Padding = UDim.new(0, 7), VerticalAlignment = Enum.VerticalAlignment.Top}, self.NotificationHolder)

    local dragging, dragStart, startPos
    top.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true; dragStart = input.Position; startPos = main.Position
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
    end)

    return self
end

function RayWind:CreateTab(name, icon)
    assert(self.Main, "Call CreateWindow before CreateTab")
    local tab = {Name = name or "Tab", Sections = {}}
    local owner, selfTheme = self, self.Theme
    local button = make("TextButton", {
        Text = (icon and (icon .. "  ") or "") .. tab.Name,
        TextSize = 12, Font = self.Theme.Font, TextColor3 = self.Theme.Muted,
        BackgroundColor3 = self.Theme.SurfaceAlt, BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 34), AutoButtonColor = false,
    }, self.Sidebar or self.Main:FindFirstChildWhichIsA("ScrollingFrame"))
    corner(button, 7)
    local page = make("ScrollingFrame", {
        Name = tab.Name, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
        BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = self.Theme.Accent,
        Visible = false, CanvasSize = UDim2.new(),
    }, self.Content)
    local layout = make("UIListLayout", {Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder}, page)
    make("UIPadding", {PaddingTop = UDim.new(0, 4), PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8)}, page)
    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        page.CanvasSize = UDim2.fromOffset(0, layout.AbsoluteContentSize.Y + 16)
    end)
    tab.Button, tab.Page = button, page
    table.insert(self.Tabs, tab)

    local function activate()
        for _, item in ipairs(self.Tabs) do
            item.Page.Visible = item == tab
            tween(item.Button, {
                BackgroundTransparency = item == tab and 0 or 1,
                TextColor3 = item == tab and self.Theme.Text or self.Theme.Muted,
            })
        end
        self.ActiveTab = tab
    end
    button.MouseButton1Click:Connect(activate)
    if #self.Tabs == 1 then activate() end

    function tab:CreateSection(sectionName)
        local section = {}
        local frame = make("Frame", {
            BackgroundColor3 = selfTheme.Surface, Size = UDim2.new(1, 0, 0, 44),
            AutomaticSize = Enum.AutomaticSize.Y, BorderSizePixel = 0,
        }, page)
        corner(frame, 9); stroke(frame, selfTheme.Border)
        local heading = label(frame, sectionName or "Section", 13, selfTheme.Text, Enum.Font.GothamBold)
        heading.Position = UDim2.fromOffset(12, 7); heading.Size = UDim2.new(1, -24, 0, 24)
        local stack = make("Frame", {Position = UDim2.fromOffset(9, 35), Size = UDim2.new(1, -18, 0, 0), BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y}, frame)
        local list = make("UIListLayout", {Padding = UDim.new(0, 6)}, stack)
        make("UIPadding", {PaddingBottom = UDim.new(0, 10)}, stack)
        list:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            stack.Size = UDim2.new(1, -18, 0, list.AbsoluteContentSize.Y + 10)
            frame.Size = UDim2.new(1, 0, 0, list.AbsoluteContentSize.Y + 48)
        end)

        local function actionButton(text, callback)
            local b = make("TextButton", {
                Text = text, TextSize = 12, Font = selfTheme.Font, TextColor3 = selfTheme.Text,
                BackgroundColor3 = selfTheme.SurfaceAlt, Size = UDim2.new(1, 0, 0, 34),
                AutoButtonColor = false,
            }, stack)
            corner(b, 7)
            b.MouseEnter:Connect(function() tween(b, {BackgroundColor3 = selfTheme.Accent}) end)
            b.MouseLeave:Connect(function() tween(b, {BackgroundColor3 = selfTheme.SurfaceAlt}) end)
            b.MouseButton1Click:Connect(function()
                if callback then
                    local ok, err = pcall(callback)
                    if not ok then owner:Notify({Title = "Callback error", Content = tostring(err)}) end
                end
            end)
            return b
        end

        function section:CreateButton(config)
            config = config or {}
            return actionButton(config.Name or "Button", config.Callback)
        end

        function section:CreateToggle(config)
            config = config or {}
            local state = config.CurrentValue == true
            local b = actionButton("", nil)
            local function refresh()
                b.Text = (config.Name or "Toggle") .. (state and "     [ON]" or "     [OFF]")
            end
            refresh()
            b.MouseButton1Click:Connect(function()
                state = not state; refresh()
                if config.Callback then
                    local ok, err = pcall(config.Callback, state)
                    if not ok then owner:Notify({Title = "Callback error", Content = tostring(err)}) end
                end
            end)
            return {Get = function() return state end, Set = function(_, v) state = v == true; refresh() end}
        end

        function section:CreateSlider(config)
            config = config or {}
            local min, max = tonumber(config.Range and config.Range[1]) or 0, tonumber(config.Range and config.Range[2]) or 100
            local value = math.clamp(tonumber(config.CurrentValue) or min, min, max)
            local holder = make("Frame", {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 54)}, stack)
            local txt = label(holder, (config.Name or "Slider") .. ": " .. tostring(value), 12, selfTheme.Text)
            txt.Size = UDim2.new(1, 0, 0, 22)
            local bar = make("TextButton", {Text = "", Position = UDim2.fromOffset(0, 29), Size = UDim2.new(1, 0, 0, 12), BackgroundColor3 = selfTheme.SurfaceAlt}, holder)
            corner(bar, 6)
            local fill = make("Frame", {Size = UDim2.new((value-min)/math.max(max-min, 1), 0, 1, 0), BackgroundColor3 = selfTheme.Accent, BorderSizePixel = 0}, bar)
            corner(fill, 6)
            local function set(v)
                value = math.clamp(v, min, max)
                fill.Size = UDim2.new((value-min)/math.max(max-min, 1), 0, 1, 0)
                txt.Text = (config.Name or "Slider") .. ": " .. tostring(value)
                if config.Callback then config.Callback(value) end
            end
            bar.MouseButton1Down:Connect(function()
                local move
                move = UserInputService.InputChanged:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseMovement then
                        local ratio = math.clamp((input.Position.X - bar.AbsolutePosition.X)/bar.AbsoluteSize.X, 0, 1)
                        set(math.floor(min + (max-min)*ratio + 0.5))
                    end
                end)
                local ended
                ended = UserInputService.InputEnded:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 then move:Disconnect(); ended:Disconnect() end
                end)
            end)
            return {Get = function() return value end, Set = function(_, v) set(tonumber(v) or min) end}
        end

        function section:CreateDropdown(config)
            config = config or {}
            local values = config.Options or {}
            local selected = config.CurrentOption or values[1]
            local b = actionButton((config.Name or "Dropdown") .. ": " .. tostring(selected or "Select"), nil)
            local index = 0
            b.MouseButton1Click:Connect(function()
                if #values == 0 then return end
                index = index % #values + 1; selected = values[index]
                b.Text = (config.Name or "Dropdown") .. ": " .. tostring(selected)
                if config.Callback then config.Callback(selected) end
            end)
            return {Get = function() return selected end, Set = function(_, v) selected = v; b.Text = (config.Name or "Dropdown") .. ": " .. tostring(v) end}
        end

        function section:CreateInput(config)
            config = config or {}
            local input = make("TextBox", {
                Text = config.Default or "", PlaceholderText = config.PlaceholderText or "Type here...",
                ClearTextOnFocus = false, TextSize = 12, Font = selfTheme.Font,
                TextColor3 = selfTheme.Text, PlaceholderColor3 = selfTheme.Muted,
                BackgroundColor3 = selfTheme.SurfaceAlt, Size = UDim2.new(1, 0, 0, 36),
            }, stack)
            corner(input, 7)
            input.FocusLost:Connect(function(enter)
                if enter and config.Callback then config.Callback(input.Text) end
            end)
            return input
        end
        return section
    end
    return tab
end

function RayWind:Destroy()
    if self.Screen then self.Screen:Destroy(); self.Screen = nil end
end

return setmetatable({}, RayWind)
