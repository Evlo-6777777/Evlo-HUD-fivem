# aypo-hud

Minimal standalone bottom-left status HUD for FiveM. Replaces the default GTA health/armor/stamina bars with a clean, compact NUI strip docked next to the minimap.

## Features

- Displays Health, Armor, Stamina, Hunger, and Thirst
- Small meta badge with Player Server ID and in-game clock
- Hides native GTA status bars (`HudCfg.HideNativeBars`)
- Auto-hides on pause menu / ESC map
- Low NUI message frequency (updates only when values actually change)
- Standalone — optional hooks for framework needs (ESX / QBCore)

## Installation

1. Drop `aypo-hud` into your server `resources/` directory.
2. Add `ensure aypo-hud` to `server.cfg`.
3. Adjust defaults in `config.lua` if needed.

## Configuration

| Option | Default | Description |
| --- | --- | --- |
| `HudCfg.TickMs` | `250` | Update interval in milliseconds |
| `HudCfg.ShowIdAndTime` | `true` | Show the ID / clock badge above the cards |
| `HudCfg.HideWhenPaused` | `true` | Hide HUD when opening the pause menu |
| `HudCfg.HideNativeBars` | `true` | Hide default GTA health, armor, and stamina bars |
| `HudCfg.DefaultHunger` | `100` | Fallback value when no framework updates it |
| `HudCfg.DefaultThirst` | `100` | Fallback value when no framework updates it |

## Exports & Events

Toggle HUD visibility (e.g. during cinematics or inventory):

```lua
exports['aypo-hud']:SetVisible(false)

## Contact me on Discord, for a custom script
