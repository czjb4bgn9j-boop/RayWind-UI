# RayWind UI

A lightweight, original Roblox Luau interface framework.

## Load

This repository must be public for Roblox clients to download the raw source without GitHub authentication. Once public:

```lua
local RayWind = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/czjb4bgn9j-boop/RayWind-UI/main/src/RayWind.lua"
))()
```

## Quick start

```lua
local Window = RayWind:CreateWindow({
    Title = "My Hub",
    Subtitle = "Powered by RayWind",
})

local Main = Window:CreateTab("Main", "🏠")
local Section = Main:CreateSection("General")

Section:CreateButton({
    Name = "Test Button",
    Callback = function()
        RayWind:Notify({Title = "RayWind", Content = "It works!"})
    end,
})
```

## Components

- `CreateWindow({Title, Subtitle, Size, Theme, Parent})`
- `CreateTab(name, icon)`
- `CreateSection(name)`
- `CreateButton({Name, Callback})`
- `CreateToggle({Name, CurrentValue, Callback})`
- `CreateSlider({Name, Range, CurrentValue, Callback})`
- `CreateDropdown({Name, Options, CurrentOption, Callback})`
- `CreateInput({PlaceholderText, Default, Callback})`
- `RayWind:Notify({Title, Content, Duration})`
- `RayWind:SetTheme({Accent = Color3.fromRGB(...)})`
- `RayWind:Destroy()`

## Notes

This is a starter release. Test in a Roblox experience you own. Executor-specific APIs such as `loadstring`, `game:HttpGet`, and `gethui` are not standard Roblox client APIs and may not be available in every environment.
