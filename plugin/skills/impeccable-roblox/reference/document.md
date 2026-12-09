# document

Read the project's UI code and write `DESIGN.md` at the project root, recording the current look
as the incumbent, not as a chosen direction. Every other command reads that file, so this is the
command to run first on a project that has none. It also writes `.ui-check` when the UI folders
are clear.

## When to use

- The project has UI but no `DESIGN.md`.
- `DESIGN.md` is stale: the UI has drifted from it.
- Before a redesign, to capture the current state as the evidence `shape` works from.
- Not for choosing a new look: that is `shape`, with mock-ups the user picks.

## Steps

### 1. Check what exists

- **`DESIGN.md` exists:** do not overwrite it silently. Show the user its status line and section
  headings, and ask which they want: **refresh** (keep its direction and any choices the user made,
  update values, surfaces and debt from the code), **overwrite** (start again from the template), or
  **merge** (add what is missing, change nothing already there). Wait for the answer. With nobody to
  answer (a headless run), change nothing and say so.
- **`.ui-check` exists:** read it; its `paths` and `theme` are where to look first. Never rewrite it
  in this command; propose changes in the report instead.

### 2. Find the UI

Locate every place the game builds UI, and say in the report where you looked:

- **UI folders.** Search the source for GUI class names and UI library calls, skipping
  `Packages/`, `ServerPackages/`, `DevPackages/` and `_Index/`:
  `ScreenGui|SurfaceGui|BillboardGui|TextLabel|TextButton|ImageButton|Frame|UIListLayout`,
  `createElement|e\("` (React-Lua), `Instance.new\("` with a GUI class, and the project's UI
  library imports. The folders where these cluster are the UI folders.
- **Mount points.** Where each ScreenGui is created or cloned, and its `ResetOnSpawn`,
  `ZIndexBehavior` and `ScreenInsets`. Where world UI (SurfaceGui, BillboardGui) is created and
  adorned.
- **A theme module**, if one exists (a file most components read colours or fonts from).
- **Shared layout math**, such as a touch-layout module that places touch controls.
- **Studio-built UI.** UI that lives only in the place file (in `StarterGui`, or as models) is not
  on disk. With the Roblox Studio MCP server connected, read it with `search_game_tree` and
  `inspect_instance`. Without it, say that part was not read.

### 3. Extract the values

Read the UI files themselves, not only a grep. For each value, note the file it comes from:

- **Colours:** every `Color3` call, grouped by role (text, surfaces, tracks, state and game meaning,
  effects). Note 3D part colours that belong to the look separately, as parts.
- **Transparency:** `BackgroundTransparency`, `TextTransparency`, `ImageTransparency` values that
  recur.
- **Type:** fonts (`Font`, `FontFace`), `TextSize` values, weights, any `TextScaled`, and sizes that
  change with device.
- **Spacing and sizes:** `UIPadding`, layout `Padding`, recurring offsets, control and panel sizes,
  `UISizeConstraint` caps.
- **Corners and strokes:** `UICorner` radii, `UIStroke` (mode, thickness, colour), legacy
  `TextStroke*` and `BorderSizePixel`.
- **Motion:** `TweenInfo` durations and easing, hold and fade times, per-frame loops and which
  `RunService` event drives them.
- **Input handling:** `PreferredInput` or `TouchEnabled`, where touch controls sit and who places
  them, gamepad selection (`SelectedObject`, `SelectionGroup`, `SelectionImageObject`), key labels.
- **Accessibility settings read:** `PreferredTextSize`, `PreferredTransparency`,
  `ReducedMotionEnabled`. Record "not read" when no file reads them.

Stop at what recurs or defines a surface. One-off values go in a surface paragraph, not the token
tables.

### 4. Map the surfaces

Sort every surface into a mode (Operate, Persuade, Read, Experience; see `SKILL.md`) or World UI.
For each, one paragraph from the code: what it shows and when, where it sits (sizes, offsets,
anchor), how it changes with device or input, its states, and what it must never cover.

### 5. Read the meaning of colour

For each colour that carries game meaning, record what it means, where it shows, and the cue
without colour (a word, icon, shape or fill), or "None". Name the biggest colour-only gap.

### 6. Record the debt

Run `bash "${CLAUDE_SKILL_DIR}/scripts/ui-check.sh" <UI folders>` and record the counts by rule and
file, with the date. Then list debt the script cannot see: accessibility settings not read, states
told apart by colour alone, `ScreenInsets` left implicit, debt outside the scanned folders.

### 7. Write `DESIGN.md`

Fill [../templates/DESIGN.md](../templates/DESIGN.md) at the project root, following its comments,
then delete them. Rules:

- The status says **incumbent, not a chosen direction**, with today's date. Never describe the
  current look as a decision nobody made.
- Every value comes from the code and names its file. Token names are proposals, marked as such.
- Describe; do not redesign. Inconsistencies go in "Consolidation candidates" and "Known debt", not
  quietly resolved in the tables.
- Omit a section or table the game has nothing for. Never invent a token, a surface or a rule.
- Use the game's own terms (its glossary, or the words it shows players) for surfaces and states.
- If a theme module exists, values stay there: the token tables name each token, its role and its
  module path, and the value column may quote the module for reference only.

### 8. Write `.ui-check`

Only when no `.ui-check` exists and the UI folders are clear (the UI code clusters in a few folders
that hold little else):

```
# impeccable-roblox: folders ui-check scans, and the theme module exempt from raw-color
paths = <UI folder> <hooks or shared UI folder>
theme = <theme module path>
hook = on            # off disables the PostToolUse hook for this project
```

Leave out `theme` when there is no theme module. When the folders are not clear (UI mixed through
gameplay code), skip the file and say why; `ui-check` then scans for UI-looking files on its own.

### 9. Report and confirm

Show the user what was written: the surfaces found, the main inconsistencies, the `ui-check`
counts, what was not read (Studio-only UI without the MCP server, folders skipped). Offer the next
step: `critique` a surface, `polish` the debt, or `shape` a new direction.

## Check

`DESIGN.md` exists at the project root with the incumbent status and today's date; every value in
it names its file; no template comments or placeholders remain; the `ui-check` counts match a run
made in this session. Nothing outside `DESIGN.md` and `.ui-check` changed.
