# RayWind UI X

RayWind UI X is the next major version of the RayWind Roblox Luau interface library.

## Loader

```lua
local RayWind = loadstring(game:HttpGet("https://raw.githubusercontent.com/czjb4bgn9j-boop/RayWind-UI/main/src/RayWindX.lua"))()
```

## Quick start

See [examples/RayWindX.lua](examples/RayWindX.lua).

## Features

- Animated draggable window with mouse/touch support
- Responsive scaling for smaller screens
- 10 built-in themes: Midnight, Ocean, Crimson, Emerald, Violet, Light, Rose, Amber, Graphite, Neon
- Font presets: Gotham, GothamMedium, GothamBold, SourceSans, SourceSansBold, Code, Arcade, SciFi
- Tabs and sections
- Buttons, labels, paragraphs, dividers
- Toggles, sliders, dropdowns, text inputs, keybinds, color pickers
- Loading overlay and toast notifications
- Runtime theme/font switching
- Callback error isolation and connection cleanup
- No external UI-library dependency

## API

- `RayWind:CreateWindow(options)`
- `Window:CreateTab(name, icon)`
- `Tab:CreateSection(title)`
- `Section:CreateButton({Name, Callback})`
- `Section:CreateToggle({Name, CurrentValue, Callback})`
- `Section:CreateSlider({Name, Range, Increment, CurrentValue, Callback})`
- `Section:CreateDropdown({Name, Options, CurrentOption, Callback})`
- `Section:CreateInput({Default, PlaceholderText, Callback})`
- `Section:CreateKeybind({Name, CurrentKey, Callback, Changed})`
- `Section:CreateColorPicker({Name, Color, Callback})`
- `Window:SetTheme("Ocean")`, `Window:SetFont("GothamBold")`
- `Window:Notify({Title, Content, Duration})`
- `Window:ShowLoading({Title, Status, Duration})`
- `Window:Destroy()`

## Notes

This is a source release, not a claim of live Roblox runtime testing. Test in a controlled Roblox Studio experience first. The library creates UI only; it does not provide executor functionality or bypass Roblox security.
