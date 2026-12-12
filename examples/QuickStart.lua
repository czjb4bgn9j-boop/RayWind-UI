-- RayWind quick-start example
local RayWind = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/czjb4bgn9j-boop/RayWind-UI/main/src/RayWind.lua"
))()

local Window = RayWind:CreateWindow({
    Title = "My Hub",
    Subtitle = "Powered by RayWind",
})

local Main = Window:CreateTab("Main", "🏠")
local Section = Main:CreateSection("General")

Section:CreateButton({
    Name = "Test Button",
    Callback = function()
        RayWind:Notify({
            Title = "RayWind",
            Content = "It works!",
        })
    end,
})

Section:CreateToggle({
    Name = "Example Toggle",
    CurrentValue = false,
    Callback = function(value)
        print("Toggle:", value)
    end,
})

Section:CreateSlider({
    Name = "Walk Speed",
    Range = {16, 100},
    Increment = 1,
    CurrentValue = 16,
    Callback = function(value)
        print("Slider:", value)
    end,
})

Section:CreateDropdown({
    Name = "Choose",
    Options = {"One", "Two", "Three"},
    CurrentOption = "One",
    Callback = function(value)
        print("Selected:", value)
    end,
})

Section:CreateInput({
    Name = "Text",
    PlaceholderText = "Enter something",
    Callback = function(text)
        print("Input:", text)
    end,
})
