# Copilot Instructions - SPLIT_TIMELINE NON-COMPLIANT

## Project Overview
GameMaker Studio 2 (IDE 2024.14) puzzle-platformer with a **dual-world mechanic**. The player switches between two overlapping realities (World A and World B) using a "mask" toggle.

## Core Architecture

### Dual-World System
- **`oPlayer.mask_on`** (boolean) controls which world is active
- World A objects (`oTest_a`) are solid when `mask_on = false`
- World B objects (`oTest_b`) are solid when `mask_on = true`  
- `oWorld_swap` manages layer visibility via `layer_set_visible()` for layers `"World_A"` and `"World_B"`
- `oTest_platforms` are **always solid** regardless of mask state

### Movement & Collision Pattern
Player collision uses **pixel-by-pixel movement loops** (see [oPlayer/Step_0.gml](objects/oPlayer/Step_0.gml)):
```gml
for (var i = 0; i < abs(movex); i++) {
    // Check oTest_platforms (always), oTest_b (if mask_on), oTest_a (if !mask_on)
    if (!_collision) x += sign(movex);
}
```
When adding new collidable objects, follow this pattern—check `mask_on` state to determine collision.

### Anti-Stuck Mechanism
If player toggles mask while inside a now-solid block, they get pushed to the **nearest edge** based on shortest distance to freedom (see proximity extraction logic in oPlayer/Step_0.gml lines 27-50).

## Object Naming Conventions
| Prefix | Purpose | Example |
|--------|---------|---------|
| `o` | Objects | `oPlayer`, `oCamera`, `oDoor` |
| `s` | Sprites | `sPlayer_temp`, `sButton` |
| `r` | Rooms | `rMain_menu`, `rPlaystage` |
| `oTest_` | World-specific platforms | `oTest_a`, `oTest_b`, `oTest_platforms` |
| `oButton_` | UI buttons (inherit from `oButton_parent`) | `oButton_play`, `oButton_quit` |

## Key Patterns

### Button Inheritance
All buttons inherit from `oButton_parent` which provides:
- `text` property (string) for label display
- `Draw_0` event with centered text rendering
- Child buttons override `Mouse_4` (left-click) for actions like `room_goto()`

### Terminal/Door Puzzle Pattern
- `oTerminal.on` starts `false`, becomes `true` on player E-key interaction
- `oDoor` checks `oTerminal.on` in Step event → `instance_destroy()` when triggered
- For new puzzles: pair a terminal child with objects that react to its `on` state

### Camera System
`oCamera` follows `oPlayer` with smoothing (`/25` factor) and room boundary clamping.

## Controls
- **WASD / Arrow Keys**: Movement
- **Space**: Toggle mask (switch worlds)
- **E**: Interact with terminals
- **Q**: Quit game (debug)
- **R**: Restart game (debug)

## Project Structure
```
objects/     → GML scripts organized by object (Create_0.gml, Step_0.gml, etc.)
sprites/     → .yy metadata + layers/ subfolders for image data
rooms/       → Room definitions (.yy files)
```
Open `.yyp` file in GameMaker Studio 2 to run the project.
