--[[
    RayWind UI X
    Modular Roblox Luau UI framework
    Version: 2.0.0
    Usage:
      local RayWind = loadstring(game:HttpGet("RAW_URL"))()
      local Window = RayWind:CreateWindow({Title="RayWind X", Theme="Midnight"})
]]
local RayWind = {}
RayWind.__index = RayWind

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local Themes = {
    Midnight = {Background=Color3.fromRGB(13,16,24),Surface=Color3.fromRGB(22,27,39),SurfaceAlt=Color3.fromRGB(31,38,53),Accent=Color3.fromRGB(105,125,255),Text=Color3.fromRGB(245,247,255),Muted=Color3.fromRGB(151,160,181),Border=Color3.fromRGB(54,63,83),Success=Color3.fromRGB(70,200,135),Danger=Color3.fromRGB(240,85,100)},
    Ocean = {Background=Color3.fromRGB(10,22,32),Surface=Color3.fromRGB(17,38,53),SurfaceAlt=Color3.fromRGB(25,53,72),Accent=Color3.fromRGB(38,180,220),Text=Color3.fromRGB(235,249,255),Muted=Color3.fromRGB(143,180,195),Border=Color3.fromRGB(40,82,101),Success=Color3.fromRGB(70,210,155),Danger=Color3.fromRGB(240,95,105)},
    Crimson = {Background=Color3.fromRGB(25,13,18),Surface=Color3.fromRGB(43,22,30),SurfaceAlt=Color3.fromRGB(59,29,40),Accent=Color3.fromRGB(235,65,100),Text=Color3.fromRGB(255,240,244),Muted=Color3.fromRGB(190,145,157),Border=Color3.fromRGB(91,48,62),Success=Color3.fromRGB(75,205,135),Danger=Color3.fromRGB(255,85,95)},
    Emerald = {Background=Color3.fromRGB(12,23,20),Surface=Color3.fromRGB(21,39,33),SurfaceAlt=Color3.fromRGB(29,54,45),Accent=Color3.fromRGB(55,205,145),Text=Color3.fromRGB(237,255,247),Muted=Color3.fromRGB(147,180,163),Border=Color3.fromRGB(48,83,67),Success=Color3.fromRGB(75,220,145),Danger=Color3.fromRGB(235,90,100)},
    Violet = {Background=Color3.fromRGB(19,14,29),Surface=Color3.fromRGB(32,24,47),SurfaceAlt=Color3.fromRGB(45,34,65),Accent=Color3.fromRGB(165,105,255),Text=Color3.fromRGB(248,242,255),Muted=Color3.fromRGB(174,157,198),Border=Color3.fromRGB(72,54,99),Success=Color3.fromRGB(80,210,150),Danger=Color3.fromRGB(245,90,115)},
    Light = {Background=Color3.fromRGB(235,239,247),Surface=Color3.fromRGB(250,251,255),SurfaceAlt=Color3.fromRGB(226,231,242),Accent=Color3.fromRGB(75,105,225),Text=Color3.fromRGB(28,34,50),Muted=Color3.fromRGB(105,114,135),Border=Color3.fromRGB(205,212,228),Success=Color3.fromRGB(35,160,105),Danger=Color3.fromRGB(215,65,80)},
    Rose = {Background=Color3.fromRGB(28,17,24),Surface=Color3.fromRGB(46,28,39),SurfaceAlt=Color3.fromRGB(63,37,53),Accent=Color3.fromRGB(245,125,175),Text=Color3.fromRGB(255,241,249),Muted=Color3.fromRGB(190,157,174),Border=Color3.fromRGB(91,58,77),Success=Color3.fromRGB(85,210,150),Danger=Color3.fromRGB(245,85,115)},
    Amber = {Background=Color3.fromRGB(27,22,13),Surface=Color3.fromRGB(45,37,22),SurfaceAlt=Color3.fromRGB(63,51,29),Accent=Color3.fromRGB(245,180,65),Text=Color3.fromRGB(255,249,235),Muted=Color3.fromRGB(190,174,140),Border=Color3.fromRGB(92,76,45),Success=Color3.fromRGB(100,205,120),Danger=Color3.fromRGB(245,90,80)},
    Graphite = {Background=Color3.fromRGB(17,18,20),Surface=Color3.fromRGB(29,30,33),SurfaceAlt=Color3.fromRGB(43,44,48),Accent=Color3.fromRGB(190,195,205),Text=Color3.fromRGB(248,248,250),Muted=Color3.fromRGB(155,158,166),Border=Color3.fromRGB(65,67,73),Success=Color3.fromRGB(90,200,140),Danger=Color3.fromRGB(235,90,95)},
    Neon = {Background=Color3.fromRGB(8,12,17),Surface=Color3.fromRGB(15,23,31),SurfaceAlt=Color3.fromRGB(22,34,43),Accent=Color3.fromRGB(0,245,210),Text=Color3.fromRGB(235,255,252),Muted=Color3.fromRGB(125,175,170),Border=Color3.fromRGB(30,75,72),Success=Color3.fromRGB(0,255,150),Danger=Color3.fromRGB(255,65,110)}
}

local Fonts = {
    Gotham=Enum.Font.Gotham, GothamMedium=Enum.Font.GothamMedium,
    GothamBold=Enum.Font.GothamBold, SourceSans=Enum.Font.SourceSans,
    SourceSansBold=Enum.Font.SourceSansBold, Code=Enum.Font.Code,
    Arcade=Enum.Font.Arcade, SciFi=Enum.Font.SciFi
}

local function make(class, props, parent)
    local object = Instance.new(class)
    for key, value in pairs(props or {}) do object[key] = value end
    object.Parent = parent
    return object
end

local function round(parent, radius)
    return make("UICorner", {CornerRadius=UDim.new(0, radius or 9)}, parent)
end

local function outline(parent, color, transparency)
    return make("UIStroke", {Color=color, Transparency=transparency or 0.35, Thickness=1}, parent)
end

local function tween(object, properties, duration)
    local animation = TweenService:Create(object, TweenInfo.new(duration or 0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), properties)
    animation:Play()
    return animation
end

local function text(parent, value, size, color, font)
    return make("TextLabel", {
        BackgroundTransparency=1, Text=tostring(value or ""), TextSize=size or 13,
        TextColor3=color, Font=font or Enum.Font.Gotham,
        TextXAlignment=Enum.TextXAlignment.Left, TextYAlignment=Enum.TextYAlignment.Center,
        Size=UDim2.new(1,0,0,22), ClipsDescendants=true
    }, parent)
end

local function connect(owner, signal, callback)
    local connection = signal:Connect(callback)
    table.insert(owner._connections, connection)
    return connection
end

local function invoke(callback, ...)
    if type(callback) ~= "function" then return end
    local ok, err = pcall(callback, ...)
    if not ok then warn("[RayWind UI X] Callback error: " .. tostring(err)) end
end

function RayWind:GetThemes()
    local names = {}
    for name in pairs(Themes) do table.insert(names, name) end
    table.sort(names)
    return names
end

function RayWind:CreateWindow(options)
    options = options or {}
    local self = setmetatable({}, RayWind)
    self._connections, self._tabs, self._destroyed = {}, {}, false
    self.ThemeName = Themes[options.Theme] and options.Theme or "Midnight"
    self.Theme = table.clone(Themes[self.ThemeName])
    self.Font = Fonts[options.Font] or Enum.Font.Gotham
    self.Title = options.Title or "RayWind UI X"
    self.Subtitle = options.Subtitle or "Modern interface framework"
    self.Size = options.Size or UDim2.fromOffset(720, 485)

    local player = Players.LocalPlayer
    local parent = options.Parent
    if not parent then
        local ok, gui = pcall(function() return CoreGui end)
        parent = ok and gui or player:WaitForChild("PlayerGui")
    end

    self.Screen = make("ScreenGui", {
        Name="RayWindUIX", ResetOnSpawn=false, ZIndexBehavior=Enum.ZIndexBehavior.Sibling,
        IgnoreGuiInset=options.IgnoreGuiInset == true
    }, parent)

    self.Main = make("Frame", {
        Name="Window", AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.fromScale(0.5,0.52),
        Size=self.Size, BackgroundColor3=self.Theme.Background, BorderSizePixel=0,
        ClipsDescendants=true
    }, self.Screen)
    round(self.Main, 14); outline(self.Main, self.Theme.Border, 0.15)

    local scale = make("UIScale", {Scale=1}, self.Main)
    self.Scale = scale
    if options.Responsive ~= false then
        local camera = workspace.CurrentCamera
        local function resize()
            if not camera then return end
            local width = camera.ViewportSize.X
            scale.Scale = math.clamp(width / 900, 0.68, 1)
        end
        if camera then
            resize()
            connect(self, camera:GetPropertyChangedSignal("ViewportSize"), resize)
        end
    end

    self.Topbar = make("Frame", {Size=UDim2.new(1,0,0,62), BackgroundColor3=self.Theme.Surface, BorderSizePixel=0}, self.Main)
    round(self.Topbar, 14)
    make("Frame", {Position=UDim2.new(0,0,1,-14), Size=UDim2.new(1,0,0,14), BackgroundColor3=self.Theme.Surface, BorderSizePixel=0}, self.Topbar)
    self.TitleLabel = text(self.Topbar, self.Title, 17, self.Theme.Text, Enum.Font.GothamBold)
    self.TitleLabel.Position=UDim2.fromOffset(18,7); self.TitleLabel.Size=UDim2.new(1,-100,0,25)
    self.SubtitleLabel = text(self.Topbar, self.Subtitle, 11, self.Theme.Muted)
    self.SubtitleLabel.Position=UDim2.fromOffset(19,33); self.SubtitleLabel.Size=UDim2.new(1,-100,0,18)

    local close = make("TextButton", {Text="×", Font=Enum.Font.Gotham, TextSize=25, TextColor3=self.Theme.Muted, BackgroundColor3=self.Theme.SurfaceAlt, BorderSizePixel=0, Size=UDim2.fromOffset(34,34), Position=UDim2.new(1,-47,0,14), AutoButtonColor=false}, self.Topbar)
    round(close, 9)
    connect(self, close.MouseButton1Click, function() self:Destroy() end)
    connect(self, close.MouseEnter, function() tween(close,{BackgroundColor3=self.Theme.Danger,TextColor3=Color3.new(1,1,1)}) end)
    connect(self, close.MouseLeave, function() tween(close,{BackgroundColor3=self.Theme.SurfaceAlt,TextColor3=self.Theme.Muted}) end)

    self.Sidebar = make("ScrollingFrame", {
        Position=UDim2.fromOffset(10,72), Size=UDim2.new(0,165,1,-84),
        BackgroundColor3=self.Theme.Surface, BorderSizePixel=0, ScrollBarThickness=3,
        ScrollBarImageColor3=self.Theme.Accent, CanvasSize=UDim2.new()
    }, self.Main)
    round(self.Sidebar, 10)
    self.TabLayout = make("UIListLayout", {Padding=UDim.new(0,5), SortOrder=Enum.SortOrder.LayoutOrder}, self.Sidebar)
    make("UIPadding", {PaddingTop=UDim.new(0,9), PaddingLeft=UDim.new(0,8), PaddingRight=UDim.new(0,8)}, self.Sidebar)
    connect(self, self.TabLayout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
        self.Sidebar.CanvasSize=UDim2.fromOffset(0,self.TabLayout.AbsoluteContentSize.Y+18)
    end)

    self.Content = make("Frame", {
        Position=UDim2.new(0,185,0,72), Size=UDim2.new(1,-195,1,-84),
        BackgroundTransparency=1, ClipsDescendants=true
    }, self.Main)

    -- Dragging supports mouse and touch.
    local dragging, dragInput, dragStart, startPosition
    connect(self, self.Topbar.InputBegan, function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging=true; dragStart=input.Position; startPosition=self.Main.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging=false end
            end)
        end
    end)
    connect(self, self.Topbar.InputChanged, function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput=input end
    end)
    connect(self, UserInputService.InputChanged, function(input)
        if dragging and input == dragInput then
            local delta=input.Position-dragStart
            self.Main.Position=UDim2.new(startPosition.X.Scale,startPosition.X.Offset+delta.X,startPosition.Y.Scale,startPosition.Y.Offset+delta.Y)
        end
    end)

    self.Main.Size=UDim2.fromOffset(0,0)
    tween(self.Main,{Size=self.Size},options.OpenDuration or 0.28)
    if options.LoadingScreen then self:ShowLoading(options.LoadingScreen) end
    return self
end

function RayWind:SetTheme(theme)
    local palette = type(theme)=="string" and Themes[theme] or theme
    if type(palette)~="table" then return false end
    for key,value in pairs(palette) do self.Theme[key]=value end
    self.ThemeName = type(theme)=="string" and theme or "Custom"
    local t=self.Theme
    self.Main.BackgroundColor3=t.Background; self.Topbar.BackgroundColor3=t.Surface
    self.Sidebar.BackgroundColor3=t.Surface
    self.TitleLabel.TextColor3=t.Text; self.SubtitleLabel.TextColor3=t.Muted
    self:Notify({Title="Theme changed",Content=self.ThemeName,Duration=2})
    return true
end

function RayWind:SetFont(font)
    local selected=Fonts[font]
    if not selected then return false end
    self.Font=selected
    self:Notify({Title="Font changed",Content=font,Duration=2})
    return true
end

function RayWind:CreateTab(name, icon)
    assert(not self._destroyed,"Window has been destroyed")
    local tab={Name=name or "Tab",Sections={}}
    local button=make("TextButton",{
        Text=(icon and (icon.."  ") or "")..tab.Name, Font=self.Font, TextSize=12,
        TextColor3=self.Theme.Muted, TextXAlignment=Enum.TextXAlignment.Left,
        BackgroundColor3=self.Theme.SurfaceAlt, BackgroundTransparency=1,
        Size=UDim2.new(1,0,0,36), AutoButtonColor=false
    },self.Sidebar)
    round(button,8)
    local page=make("ScrollingFrame",{
        Name=tab.Name, Size=UDim2.fromScale(1,1), BackgroundTransparency=1,
        BorderSizePixel=0, ScrollBarThickness=3, ScrollBarImageColor3=self.Theme.Accent,
        CanvasSize=UDim2.new(), Visible=false
    },self.Content)
    local layout=make("UIListLayout",{Padding=UDim.new(0,10),SortOrder=Enum.SortOrder.LayoutOrder},page)
    make("UIPadding",{PaddingTop=UDim.new(0,2),PaddingLeft=UDim.new(0,2),PaddingRight=UDim.new(0,8),PaddingBottom=UDim.new(0,8)},page)
    connect(self,layout:GetPropertyChangedSignal("AbsoluteContentSize"),function() page.CanvasSize=UDim2.fromOffset(0,layout.AbsoluteContentSize.Y+12) end)
    tab.Button,tab.Page=button,page
    table.insert(self._tabs,tab)
    local function activate()
        for _,other in ipairs(self._tabs) do
            local active=other==tab
            other.Page.Visible=active
            tween(other.Button,{BackgroundTransparency=active and 0 or 1,TextColor3=active and self.Theme.Text or self.Theme.Muted})
        end
        page.Position=UDim2.fromOffset(8,0)
        page.Visible=true
        tween(page,{Position=UDim2.fromOffset(0,0)},0.16)
        self.ActiveTab=tab
    end
    connect(self,button.MouseButton1Click,activate)
    connect(self,button.MouseEnter,function() if self.ActiveTab~=tab then tween(button,{BackgroundTransparency=0.45}) end end)
    connect(self,button.MouseLeave,function() if self.ActiveTab~=tab then tween(button,{BackgroundTransparency=1}) end end)
    if #self._tabs==1 then activate() end

    local selfWindow = self
    function tab:CreateSection(title)
        local section={}
        local card=make("Frame",{BackgroundColor3=selfWindow.Theme.Surface,BorderSizePixel=0,Size=UDim2.new(1,0,0,50),AutomaticSize=Enum.AutomaticSize.Y},page)
        round(card,10); outline(card,selfWindow.Theme.Border,0.5)
        local heading=text(card,title or "Section",13,selfWindow.Theme.Text,Enum.Font.GothamBold)
        heading.Position=UDim2.fromOffset(12,7); heading.Size=UDim2.new(1,-24,0,23)
        local holder=make("Frame",{Position=UDim2.fromOffset(9,34),Size=UDim2.new(1,-18,0,0),BackgroundTransparency=1,AutomaticSize=Enum.AutomaticSize.Y},card)
        local list=make("UIListLayout",{Padding=UDim.new(0,7),SortOrder=Enum.SortOrder.LayoutOrder},holder)
        make("UIPadding",{PaddingBottom=UDim.new(0,10)},holder)
        connect(selfWindow,list:GetPropertyChangedSignal("AbsoluteContentSize"),function() card.Size=UDim2.new(1,0,0,list.AbsoluteContentSize.Y+49) end)

        local function row(label, height)
            local frame=make("Frame",{Size=UDim2.new(1,0,0,height or 36),BackgroundColor3=selfWindow.Theme.SurfaceAlt,BorderSizePixel=0},holder)
            round(frame,7)
            return frame
        end
        function section:CreateLabel(config)
            config=type(config)=="table" and config or {Text=config}
            local frame=row(config.Text,config.Height or 30)
            local lbl=text(frame,config.Text or "Label",config.TextSize or 12,selfWindow.Theme.Muted,selfWindow.Font)
            lbl.Position=UDim2.fromOffset(10,0); lbl.Size=UDim2.new(1,-20,1,0)
            return lbl
        end
        function section:CreateParagraph(config)
            config=config or {}
            local frame=row("",config.Height or 62)
            local titleLabel=text(frame,config.Title or "Information",12,selfWindow.Theme.Text,Enum.Font.GothamBold)
            titleLabel.Position=UDim2.fromOffset(10,5); titleLabel.Size=UDim2.new(1,-20,0,20)
            local body=text(frame,config.Content or "",11,selfWindow.Theme.Muted,selfWindow.Font)
            body.Position=UDim2.fromOffset(10,25); body.Size=UDim2.new(1,-20,0,30); body.TextWrapped=true; body.TextYAlignment=Enum.TextYAlignment.Top
            return {Frame=frame,Title=titleLabel,Content=body}
        end
        function section:CreateButton(config)
            config=config or {}
            local b=make("TextButton",{Text=config.Name or "Button",Font=selfWindow.Font,TextSize=12,TextColor3=selfWindow.Theme.Text,BackgroundColor3=selfWindow.Theme.SurfaceAlt,BorderSizePixel=0,Size=UDim2.new(1,0,0,36),AutoButtonColor=false},holder)
            round(b,7)
            connect(selfWindow,b.MouseEnter,function() tween(b,{BackgroundColor3=selfWindow.Theme.Accent}) end)
            connect(selfWindow,b.MouseLeave,function() tween(b,{BackgroundColor3=selfWindow.Theme.SurfaceAlt}) end)
            connect(selfWindow,b.MouseButton1Click,function() tween(b,{BackgroundColor3=selfWindow.Theme.Accent},0.08); invoke(config.Callback) end)
            return b
        end
        function section:CreateToggle(config)
            config=config or {}
            local state=config.CurrentValue==true
            local frame=row("",38)
            local lbl=text(frame,config.Name or "Toggle",12,selfWindow.Theme.Text,selfWindow.Font)
            lbl.Position=UDim2.fromOffset(10,0); lbl.Size=UDim2.new(1,-65,1,0)
            local track=make("TextButton",{Text="",AutoButtonColor=false,BorderSizePixel=0,BackgroundColor3=state and selfWindow.Theme.Accent or selfWindow.Theme.Border,Size=UDim2.fromOffset(38,21),Position=UDim2.new(1,-49,0.5,-10.5)},frame)
            round(track,12)
            local dot=make("Frame",{BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,Size=UDim2.fromOffset(15,15),Position=UDim2.fromOffset(state and 20 or 3,3)},track); round(dot,10)
            local control={}
            function control:Set(value)
                state=value==true
                tween(track,{BackgroundColor3=state and selfWindow.Theme.Accent or selfWindow.Theme.Border})
                tween(dot,{Position=UDim2.fromOffset(state and 20 or 3,3)})
                invoke(config.Callback,state)
            end
            function control:Get() return state end
            connect(selfWindow,track.MouseButton1Click,function() control:Set(not state) end)
            return control
        end
        function section:CreateSlider(config)
            config=config or {}
            local min,max=tonumber(config.Range and config.Range[1]) or 0,tonumber(config.Range and config.Range[2]) or 100
            if max<min then min,max=max,min end
            local value=math.clamp(tonumber(config.CurrentValue) or min,min,max)
            local frame=row("",52)
            local lbl=text(frame,(config.Name or "Slider")..": "..tostring(value),12,selfWindow.Theme.Text,selfWindow.Font)
            lbl.Position=UDim2.fromOffset(10,3); lbl.Size=UDim2.new(1,-20,0,20)
            local bar=make("TextButton",{Text="",AutoButtonColor=false,BorderSizePixel=0,BackgroundColor3=selfWindow.Theme.Border,Position=UDim2.fromOffset(10,32),Size=UDim2.new(1,-20,0,8)},frame); round(bar,8)
            local fill=make("Frame",{BackgroundColor3=selfWindow.Theme.Accent,BorderSizePixel=0,Size=UDim2.new((value-min)/math.max(max-min,1),0,1,0)},bar); round(fill,8)
            local control={}
            local function set(v)
                value=math.clamp(v,min,max)
                local step=tonumber(config.Increment) or 1
                if step>0 then value=math.clamp(min+math.floor((value-min)/step+0.5)*step,min,max) end
                lbl.Text=(config.Name or "Slider")..": "..tostring(value)
                tween(fill,{Size=UDim2.new((value-min)/math.max(max-min,1),0,1,0)},0.08)
                invoke(config.Callback,value)
            end
            function control:Set(v) set(tonumber(v) or min) end
            function control:Get() return value end
            local held=false
            connect(selfWindow,bar.MouseButton1Down,function(x) held=true; set(min+(max-min)*math.clamp((x-bar.AbsolutePosition.X)/bar.AbsoluteSize.X,0,1)) end)
            connect(selfWindow,UserInputService.InputChanged,function(input) if held and input.UserInputType==Enum.UserInputType.MouseMovement then set(min+(max-min)*math.clamp((input.Position.X-bar.AbsolutePosition.X)/bar.AbsoluteSize.X,0,1)) end end)
            connect(selfWindow,UserInputService.InputEnded,function(input) if input.UserInputType==Enum.UserInputType.MouseButton1 then held=false end end)
            return control
        end
        function section:CreateDropdown(config)
            config=config or {}
            local options=config.Options or {}
            local selected=config.CurrentOption or options[1]
            local open=false
            local frame=row("",38); frame.ClipsDescendants=true
            local button=make("TextButton",{Text=(config.Name or "Dropdown")..": "..tostring(selected or "Select"),Font=selfWindow.Font,TextSize=12,TextColor3=selfWindow.Theme.Text,TextXAlignment=Enum.TextXAlignment.Left,BackgroundTransparency=1,Position=UDim2.fromOffset(10,0),Size=UDim2.new(1,-20,0,36)},frame)
            local list=make("Frame",{Position=UDim2.fromOffset(0,38),Size=UDim2.new(1,0,0,0),BackgroundTransparency=1},frame)
            local layout=make("UIListLayout",{Padding=UDim.new(0,3)},list)
            local control={}
            local function choose(option)
                selected=option; button.Text=(config.Name or "Dropdown")..": "..tostring(option)
                invoke(config.Callback,option)
                open=false; tween(frame,{Size=UDim2.new(1,0,0,38)})
            end
            local function populate(filter)
                for _,child in ipairs(list:GetChildren()) do if child:IsA("TextButton") then child:Destroy() end end
                local count=0
                for _,option in ipairs(options) do
                    if not filter or string.find(string.lower(tostring(option)),string.lower(filter),1,true) then
                        count+=1
                        local item=make("TextButton",{Text=tostring(option),Font=selfWindow.Font,TextSize=11,TextColor3=selfWindow.Theme.Muted,BackgroundColor3=selfWindow.Theme.SurfaceAlt,BorderSizePixel=0,Size=UDim2.new(1,0,0,28)},list)
                        round(item,6); connect(selfWindow,item.MouseButton1Click,function() choose(option) end)
                    end
                end
                list.Size=UDim2.new(1,0,0,math.min(count,5)*31)
            end
            populate()
            connect(selfWindow,button.MouseButton1Click,function()
                open=not open
                if open then tween(frame,{Size=UDim2.new(1,0,0,40+list.Size.Y.Offset)}) else tween(frame,{Size=UDim2.new(1,0,0,38)}) end
            end)
            function control:Get() return selected end
            function control:Set(value) if table.find(options,value) then choose(value) end end
            function control:Refresh(newOptions) options=newOptions or {}; populate() end
            function control:Search(query) populate(query) end
            return control
        end
        function section:CreateInput(config)
            config=config or {}
            local frame=row("",38)
            local box=make("TextBox",{Text=config.Default or "",PlaceholderText=config.PlaceholderText or "Type here...",Font=selfWindow.Font,TextSize=12,TextColor3=selfWindow.Theme.Text,PlaceholderColor3=selfWindow.Theme.Muted,BackgroundColor3=selfWindow.Theme.SurfaceAlt,BorderSizePixel=0,ClearTextOnFocus=false,Position=UDim2.fromOffset(6,4),Size=UDim2.new(1,-12,1,-8)},frame)
            round(box,6)
            connect(selfWindow,box.FocusLost,function(enter) if enter or config.FireOnFocusLost then invoke(config.Callback,box.Text) end end)
            return {Input=box,Get=function() return box.Text end,Set=function(_,v) box.Text=tostring(v) end}
        end
        function section:CreateKeybind(config)
            config=config or {}
            local key=config.CurrentKey or Enum.KeyCode.RightShift
            local waiting=false
            local frame=row("",36)
            local label=text(frame,config.Name or "Keybind",12,selfWindow.Theme.Text,selfWindow.Font)
            label.Position=UDim2.fromOffset(10,0); label.Size=UDim2.new(1,-100,1,0)
            local button=make("TextButton",{Text=key.Name,Font=selfWindow.Font,TextSize=11,TextColor3=selfWindow.Theme.Text,BackgroundColor3=selfWindow.Theme.Surface,BorderSizePixel=0,Size=UDim2.fromOffset(82,26),Position=UDim2.new(1,-91,0.5,-13)},frame); round(button,6)
            connect(selfWindow,button.MouseButton1Click,function() waiting=true; button.Text="Press key..." end)
            connect(selfWindow,UserInputService.InputBegan,function(input,processed)
                if waiting and input.UserInputType==Enum.UserInputType.Keyboard then
                    key=input.KeyCode; waiting=false; button.Text=key.Name; invoke(config.Changed,key)
                elseif not processed and input.KeyCode==key and not waiting then invoke(config.Callback,key) end
            end)
            return {Get=function() return key end,Set=function(_,v) if typeof(v)=="EnumItem" then key=v; button.Text=v.Name end end}
        end
        function section:CreateColorPicker(config)
            config=config or {}
            local color=config.Color or selfWindow.Theme.Accent
            local frame=row("",38)
            local label=text(frame,config.Name or "Color",12,selfWindow.Theme.Text,selfWindow.Font)
            label.Position=UDim2.fromOffset(10,0); label.Size=UDim2.new(1,-70,1,0)
            local swatch=make("TextButton",{Text="",BackgroundColor3=color,BorderSizePixel=0,Size=UDim2.fromOffset(34,23),Position=UDim2.new(1,-45,0.5,-11.5)},frame); round(swatch,6)
            local control={}
            function control:Get() return color end
            function control:Set(value) if typeof(value)=="Color3" then color=value; swatch.BackgroundColor3=value; invoke(config.Callback,value) end end
            connect(selfWindow,swatch.MouseButton1Click,function()
                -- A simple hue cycle keeps the picker dependency-free.
                local h,s,v=Color3.toHSV(color); control:Set(Color3.fromHSV((h+0.08)%1,s,v))
            end)
            return control
        end
        function section:CreateDivider()
            local line=make("Frame",{Size=UDim2.new(1,0,0,1),BackgroundColor3=selfWindow.Theme.Border,BorderSizePixel=0},holder)
            return line
        end
        table.insert(tab.Sections,section)
        return section
    end

    return tab
end

function RayWind:Notify(config)
    config=config or {}
    if not self.Screen or self._destroyed then return end
    local holder=self.NotificationHolder
    if not holder then
        holder=make("Frame",{Name="Notifications",AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,-14,1,-14),Size=UDim2.fromOffset(280,300),BackgroundTransparency=1},self.Screen)
        make("UIListLayout",{VerticalAlignment=Enum.VerticalAlignment.Bottom,Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.LayoutOrder},holder)
        self.NotificationHolder=holder
    end
    local card=make("Frame",{BackgroundColor3=self.Theme.Surface,BorderSizePixel=0,Size=UDim2.fromOffset(280,66),BackgroundTransparency=1},holder)
    round(card,9); outline(card,self.Theme.Border,0.2)
    local title=text(card,config.Title or "RayWind",13,self.Theme.Text,Enum.Font.GothamBold); title.Position=UDim2.fromOffset(12,6); title.Size=UDim2.new(1,-24,0,22)
    local body=text(card,config.Content or "",11,self.Theme.Muted,self.Font); body.Position=UDim2.fromOffset(12,29); body.Size=UDim2.new(1,-24,0,25)
    tween(card,{BackgroundTransparency=0})
    task.delay(tonumber(config.Duration) or 3,function()
        if card.Parent then tween(card,{BackgroundTransparency=1},0.18); task.wait(0.2); if card.Parent then card:Destroy() end end
    end)
    return card
end

function RayWind:ShowLoading(config)
    config=config or {}
    local overlay=make("Frame",{Name="LoadingOverlay",Size=UDim2.fromScale(1,1),BackgroundColor3=self.Theme.Background,BackgroundTransparency=0.05,ZIndex=20},self.Screen)
    local title=text(overlay,config.Title or self.Title,22,self.Theme.Text,Enum.Font.GothamBold); title.TextXAlignment=Enum.TextXAlignment.Center; title.AnchorPoint=Vector2.new(0.5,0.5); title.Position=UDim2.fromScale(0.5,0.43); title.Size=UDim2.new(1,-30,0,35); title.ZIndex=21
    local status=text(overlay,config.Status or "Preparing interface...",12,self.Theme.Muted,self.Font); status.TextXAlignment=Enum.TextXAlignment.Center; status.AnchorPoint=Vector2.new(0.5,0.5); status.Position=UDim2.fromScale(0.5,0.51); status.Size=UDim2.new(1,-30,0,24); status.ZIndex=21
    local bar=make("Frame",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.57),Size=UDim2.fromOffset(230,6),BackgroundColor3=self.Theme.Border,BorderSizePixel=0,ZIndex=21},overlay); round(bar,6)
    local fill=make("Frame",{Size=UDim2.new(0,0,1,0),BackgroundColor3=self.Theme.Accent,BorderSizePixel=0,ZIndex=22},bar); round(fill,6)
    tween(fill,{Size=UDim2.fromScale(1,1)},tonumber(config.Duration) or 1.2)
    task.delay(tonumber(config.Duration) or 1.2,function()
        if overlay.Parent then tween(overlay,{BackgroundTransparency=1},0.25); task.wait(0.27); overlay:Destroy() end
    end)
    return {SetStatus=function(_,value) status.Text=tostring(value) end,Destroy=function() if overlay.Parent then overlay:Destroy() end end}
end

function RayWind:Destroy()
    if self._destroyed then return end
    self._destroyed=true
    for _,connection in ipairs(self._connections) do pcall(function() connection:Disconnect() end) end
    self._connections={}
    if self.Screen then self.Screen:Destroy(); self.Screen=nil end
end

RayWind.Themes=Themes
RayWind.Fonts=Fonts
return RayWind
