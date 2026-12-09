# Craft floor

Read this right before any UI edit, small ones included, and build without announcing the
checklist. `DESIGN.md` or a direction the user picked overrides anything here except a line marked
**ban**; your own habit does not.

## Mechanical floor: `ui-check`

Run `bash "${CLAUDE_SKILL_DIR}/scripts/ui-check.sh" <files>` from the project root after every UI
edit. It prints `path:line: rule: message` per finding and exits 1 if there is any. With no paths it
scans the folders `.ui-check` names, or UI-looking files under `src/`. The plugin's hook runs it on
each UI file you edit when the hook is on; run it yourself over the whole change anyway. Unless the
project also runs it in CI, nothing else will catch these for you.

| Rule | Catches | Do instead |
|---|---|---|
| `legacy-font` | `Enum.Font.Gotham*`, `Enum.Font.Arial*` | Builder Sans: `Enum.Font.BuilderSans`, `BuilderSansMedium`, `BuilderSansBold`, `BuilderSansExtraBold`; for new work `FontFace = Font.fromEnum(Enum.Font.BuilderSansBold)` |
| `text-scaled` | `TextScaled = true` | a fixed `TextSize` from the type scale; world UI on a fixed canvas may keep it with an allow comment |
| `raw-color` | `Color3.fromRGB/new/fromHex/fromHSV` outside the theme module | a token: read the theme module (`.ui-check` `theme`), or copy the value from `DESIGN.md` while there is none |
| `rich-color` | a literal colour in rich-text markup: `<font color="#ff0000">`, `rgb(...)`, also `<stroke>` and `<mark>` | build the tag from a token: `'<font color="#' .. Theme.accent:ToHex() .. '">'` |
| `touch-enabled` | `UserInputService.TouchEnabled` used to pick UI | `UserInputService.PreferredInput` (touch laptops report `TouchEnabled`) |
| `text-stroke` | `TextStrokeTransparency`, `TextStrokeColor3` | a `UIStroke` child with `ApplyStrokeMode = Contextual` |
| `border-pixel` | `BorderSizePixel > 0` | a `UIStroke` child with `ApplyStrokeMode = Border` |
| `legacy-wait` | bare `wait`, `spawn`, `delay` | `task.wait`, `task.spawn`, `task.delay` |

To keep a permanent exception, put `-- ui-check: allow <rule> <reason>` on the same line or the line
above: `TextScaled = true, -- ui-check: allow text-scaled fixed SurfaceGui canvas, see world-ui.md`.
An allow without a reason is a finding in review.

An allow comment never defers a fix. When the file you change must keep matching a sibling that
breaks the same rule (a Sprint button next to a Dash button), fix the sibling too if each fix is a
line or two (a font, `PreferredInput`, a `UIStroke` swap) and say so in the report. Only when the
sibling's fix is real work: fix the file you were asked to change, leave the sibling's finding
standing in `ui-check`, and name it in the report as the next change.

A clean run proves only these eight rules. Everything below needs your eyes on a capture.

When the script cannot run (no shell, or the shell was refused), apply the rules by search instead
of dropping them: search the files with your search tool for each rule's pattern (`Enum.Font.Gotham`,
`Enum.Font.Arial`, `TextScaled = true`, `Color3.from` and `Color3.new`, `color="#` and `color="rgb(`,
`TouchEnabled`, `TextStroke`, `BorderSizePixel`, bare `wait(`, `spawn(`, `delay(`). Report each hit
under its rule name with its fix from the table, the way a `ui-check` line would read, and say the
findings came from a search because the script did not run.

## Verify on the built result

Each line is a check on what renders, not an intention. Run them together in one look at each
capture from the capture set in [adapt.md](adapt.md#the-capture-set).

- **Job.** You can say in one sentence what this screen is for and what the player reads first. If
  everything has equal weight, nothing does.
- **Contrast over the world.** HUD text floats over a moving 3D scene, so no single background
  exists. Text that must be read mid-round gets a `UIStroke` (Contextual) or a backing panel. Check
  it against the brightest and the darkest spot on the map, not one lucky frame. Body text aims at
  4.5:1 against its backing, large text 3:1. When you set or change a text or fill colour, compute
  the ratio of the text against its own fill for every state with the `contrast` function in
  [colorize.md](colorize.md) (ignore transparency and the world behind), and put the numbers in the
  report, for example "label on fill: on 6.2:1, off 11.8:1". Do not estimate by eye.
- **Colour is never the only signal.** Every state (ready, cooling down, locked, selected, low
  health, hit, miss) also changes shape, icon, text, fill level or outline thickness. A brighter or
  more opaque version of the same element is still colour: a disc that goes from dark to amber
  passes the greyscale test but still makes the player decode a shade. Add a word ("ON", "READY"),
  an icon, a shape or a fill level the player can read without comparing two states.
- **States.** Every control has default, pressed, disabled or locked, and its gamepad-selected look.
  Every surface has its empty, loading and error look (see [polish.md](polish.md)). "Locked" is not
  just a grey tint.
- **Layout owner.** Each container has one owner of child placement: a `UIListLayout`,
  `UIGridLayout`, `UIPadding`, or shared math such as a touch-layout module. Never hand-set
  `Position` on a child a layout already places, and never guess offsets inside a managed layout.
- **Fit.** Sum widths, gaps, padding and stroke thickness; the content fits its parent at the
  smallest viewport. Text fits at the largest PreferredTextSize (`TextFits` is true, nothing clipped).
- **Spacing.** Tight inside a group, clearly larger between groups, from one spacing scale.
- **Type.** One family (Builder Sans unless `DESIGN.md` chose another) with clear steps in size and
  weight from a small scale. No `TextScaled` on ScreenGui text: it ignores the player's
  PreferredTextSize.
- **Insets.** Tapped or read UI sits inside `CoreUISafeInsets`. Nothing sits under the topbar
  (`GuiService.TopbarInset`), the thumbstick zone (bottom left) or the jump button (bottom right).
- **Input parity.** Touch, gamepad, keyboard and reduced motion each get equivalent feedback. A
  hover-only cue does not exist for touch or gamepad.
- **Motion.** One authored moment per surface at most; everything else is quick feedback. Exits
  faster than entrances. Reduced motion keeps the meaning (see [animate.md](animate.md)).
- **The parts you did not draw.** Roblox draws the gamepad selection ring, the topbar, chat, the
  player list, the thumbstick and the jump button. They ship with the design too: theme the
  selection look (`SelectionImageObject`) from the tokens, and lay out around the core UI rather
  than on top of it.
- **Copy.** The game's terms exactly (its glossary, or the words it already shows players).
  Controls name their action. Messages say what happened and what to do next.
- **Coverage.** Everything the request asked for is on screen and findable in seconds.

## Refuse

These are game-UI defaults, not bans, unless marked. Reaching for one when the choice was free means
you were not deciding; recognizing one means rewriting the element, not softening it.

Screen scaffolds:

- **Oversized shells.** A panel far larger than its content, or a bar at 75% of the screen width that
  turns into a billboard on a TV. Size to content, cap with `UISizeConstraint`, switch layout per
  `ViewportDisplaySize`.
- Same-size cards of icon, heading and text as the whole structure. Nested panels inside panels.
- **Ban:** a small label above a heading (an eyebrow or kicker). The heading carries itself.
- A modal for something that needs neither interruption nor protected focus. Mid-round, almost
  nothing does.
- Section numbers (01, 02, 03) unless the order is information the player needs.

Surface habits:

- Gradient text (`UIGradient` on a label) as emphasis. Use size or weight.
- Glow, blur and glass as decoration rather than as a named effect the direction chose.
- A coloured bar down one side of a rounded panel to mark state. Use a full `UIStroke`, a tint, or a
  leading icon or label.
- Hard offset drop shadows (a black copy of the frame shifted a few pixels) outside a direction that
  chose them.
- The thick black outline, bubbly font and saturated gradient button of a generic simulator game,
  unless `DESIGN.md` chose it.
- Emoji or Unicode symbols standing in for icons. They render differently per platform. Icons are
  drawn images, one family, one stroke weight.
- **A style pasted over unrelated art.** A look copied from another game or a template that ignores
  this game's world and the incumbent `DESIGN.md`.
- A legacy face (Gotham, Arial, SourceSans) as the game's voice. Builder Sans is the floor; a display
  face from Roblox's font library for Persuade or Experience surfaces is a direction choice made in
  `shape`, never the closest-looking font picked by habit.
- Dark or light picked by habit. Pick from the scene: a phone in daylight, a TV across a dark room.
- Decorative symbols tied to militarism, supremacy or hate movements, whatever the theme. **Ban.**

The floor holds the mechanics; it never picks the direction. With every check green, spend the
effort on the direction in `DESIGN.md`, and when torn between refined and committed, commit.
