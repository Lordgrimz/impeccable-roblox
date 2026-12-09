# Design System: <Game name>

<!-- Template for /impeccable-roblox document. Replace every <placeholder>, delete every HTML
comment, and delete a subsection the game has nothing for rather than inventing values. Every value
comes from the code and names its file. -->

**Status:** Incumbent look, recorded from the code on <YYYY-MM-DD>. Not a chosen direction: a new
direction is a later `shape` run with mock-ups the owner picks.

<!-- After a `shape` run the user approved, replace the status with:
**Status:** Chosen direction "<name>", picked on <YYYY-MM-DD>. -->

<!-- Where values live. Pick one line and delete the other. -->
Values live in `<theme module path>`. This file keeps token names, roles and reasons only.
Values live here until a theme module exists; components copy them from here.

Every value below comes from the code. File names are under `<main UI folder>` unless a path is
given. `ui-check` flags the conventions this file names as debt.

## 1. Direction (today)

<!-- One paragraph: how the UI looks and feels as a whole today. Chrome or none, panels or floating
elements, the shape of controls, the type voice, how text stays readable over the 3D world, what
colour is used for. Describe; do not judge here. -->

<!-- One paragraph: what is inconsistent today. Near-duplicate colours, competing type weights,
mixed stroke styles, legacy fonts. -->

## 2. Surfaces

| Group | Surfaces |
|---|---|
| Operate (in-round HUD) | <for example: health bar, ability buttons, round timer, currency counter> |
| Persuade | <menus, shop, Robux offers, or "none yet"> |
| Read | <tutorial, help, settings, or "none yet"> |
| Experience | <death screen, round end, level up, or "none yet"> |
| World UI | <nameplates, overhead bars, signs, kiosks, or "none yet"> |

<!-- One line on the ScreenGuis: their names, where they are created, ResetOnSpawn,
ZIndexBehavior, ScreenInsets. One line on who places touch controls (a touch-layout module, or
"each component on its own"). -->

<!-- One short paragraph per surface, in this shape: -->
**<Surface>** (`<file>`). <What it shows and when.> <Where it sits, with sizes and offsets.> <How it
changes with device or input.> <Its states.> Must never cover: <what it must stay clear of>.

## 3. Tokens

Token names are proposals until a theme module adopts them. "Used in" lists files.

### Colors

| Token | Value | Role | Used in |
|---|---|---|---|
| `<text.primary>` | `Color3.fromRGB(<r>, <g>, <b>)` | <role> | <files> |

<!-- Group by role: text, surfaces, tracks, signals (state and game meaning), effects. Keep 3D part
colours that belong to the look (a board's frame, a glow) in their own table, marked as parts. -->

### Consolidation candidates

<!-- The same value under several names, the same role at several values, near-duplicates
(two reds for one meaning). One bullet each, with the values. -->

### Transparency

| Token | Value | Role | Used in |
|---|---|---|---|
| `<alpha.control>` | <0.2> | <role> | <files> |

### Type

| Token | Font | Size | Role | Used in |
|---|---|---|---|---|
| `<type.label>` | `<Enum.Font... or Font.fromEnum(...)>` | <px> | <role> | <files> |

<!-- One line on the weights in use and any size that changes with device. -->

### Spacing

| Token | Value | Role | Used in |
|---|---|---|---|
| `<space.edge>` | <px> | <role> | <files> |

### Sizes

| Token | Value | Role | Used in |
|---|---|---|---|
| `<size.button>` | <px> | <role> | <files> |

<!-- If touch controls have their own layout math, add a table: spot, size and offsets per layout
(small and large). -->

### Corners and strokes

| Token | Value | Role | Used in |
|---|---|---|---|
| `<corner.panel>` | `UDim.new(<scale>, <offset>)` | <role> | <files> |
| `<stroke.text>` | <UIStroke, ApplyStrokeMode, Thickness, colour; or legacy TextStroke> | <role> | <files> |

### Motion

| Token | Value | Role | Used in |
|---|---|---|---|
| `<motion.resultFade>` | <seconds, easing> | <role> | <files> |

<!-- One line on how motion is driven: TweenService, bindings, per-frame loops (which event). -->

## 4. Meaning of colour

| Colour | Means | Where | Cue without colour |
|---|---|---|---|
| <Green `signal.success`> | <meaning> | <where> | <the non-colour cue, "Partial: ...", or "None."> |

<!-- One line naming the biggest gap: a state told apart by hue alone. -->

## 5. Known debt

`ui-check` on <YYYY-MM-DD> reports <N> findings in <folders scanned>:

| Rule | Count | Files |
|---|---|---|
| `legacy-font` | <n> | <files> |
| `text-scaled` | <n> | <files> |
| `raw-color` | <n> | <files> |
| `rich-color` | <n> | <files> |
| `touch-enabled` | <n> | <files> |
| `text-stroke` | <n> | <files> |
| `border-pixel` | <n> | <files> |
| `legacy-wait` | <n> | <files> |

<!-- Then one bullet per piece of debt, with the fix and the files: legacy fonts to Builder Sans,
TouchEnabled to PreferredInput, TextStroke to UIStroke, raw colours to a theme module, ScreenInsets
left implicit, accessibility settings not read (PreferredTextSize, PreferredTransparency,
ReducedMotionEnabled), states told apart by colour alone. Name debt outside the scanned folders
too. -->
