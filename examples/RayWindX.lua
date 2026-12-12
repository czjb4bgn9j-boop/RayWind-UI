local RayWind = loadstring(game:HttpGet("https://raw.githubusercontent.com/czjb4bgn9j-boop/RayWind-UI/main/src/RayWindX.lua"))()

local Window = RayWind:CreateWindow({
    Title = "RayWind UI X",
    Subtitle = "Version 2.0",
    Theme = "Midnight", -- Midnight, Ocean, Crimson, Emerald, Violet, Light, Rose, Amber, Graphite, Neon
    Font = "Gotham",
    Size = UDim2.fromOffset(720, 485),
    Responsive = true,
    LoadingScreen = {Title = "RayWind UI X", Status = "Loading components...", Duration = 1.4}
})

local Main = Window:CreateTab("Main", "⌂")
local Controls = Main:CreateSection("Components")

Controls:CreateButton({Name = "Notify me", Callback = function()
    Window:Notify({Title = "RayWind UI X", Content = "Everything is working!", Duration = 3})
end})

local Enabled = Controls:CreateToggle({Name = "Example toggle", CurrentValue = true, Callback = function(value)
    print("Toggle:", value)
end})

local Amount = Controls:CreateSlider({Name = "Amount", Range = {0, 100}, Increment = 5, CurrentValue = 25, Callback = function(value)
    print("Slider:", value)
end})

local Mode = Controls:CreateDropdown({Name = "Mode", Options = {"Easy", "Normal", "Hard"}, CurrentOption = "Normal", Callback = function(value)
    print("Mode:", value)
end})

Controls:CreateInput({Name = "Name", PlaceholderText = "Enter a name...", Callback = function(value)
    print("Input:", value)
end})

Controls:CreateKeybind({Name = "Action key", CurrentKey = Enum.KeyCode.RightShift, Callback = function(key)
    print("Pressed:", key.Name)
end})

Controls:CreateColorPicker({Name = "Accent color", Color = Color3.fromRGB(105, 125, 255), Callback = function(color)
    print("Color:", color)
end})

local Settings = Window:CreateTab("Settings", "⚙")
local ThemeSection = Settings:CreateSection("Appearance")
ThemeSection:CreateButton({Name = "Use Ocean theme", Callback = function() Window:SetTheme("Ocean") end})
ThemeSection:CreateButton({Name = "Use Neon theme", Callback = function() Window:SetTheme("Neon") end})
ThemeSection:CreateButton({Name = "Use Light theme", Callback = function() Window:SetTheme("Light") end})
ThemeSection:CreateButton({Name = "Change font", Callback = function() Window:SetFont("GothamBold") end})
ThemeSection:CreateButton({Name = "Close UI", Callback = function() Window:Destroy() end})
