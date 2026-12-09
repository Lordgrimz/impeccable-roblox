# Evals

Three cases for `claude plugin eval`, each run against a small fixture project: a Rojo and
React-Lua HUD for a round-based game. The fixture does not need to run; it has no `Packages/`.

| Case | Command it exercises | Checks |
|---|---|---|
| `critique-hud` | critique | ranked findings with file:line evidence, the planted issues found, no files changed |
| `fix-sprint-button` | polish / colorize on one component | Sprint rebuilt to match Dash with a non-color on/off cue and readable contrast |
| `shape-death-screen` | shape | a plan, not code, that covers devices, gamepad, server time and the existing death effect |

## Run

From the repository root:

```
claude plugin eval . --scaffold --allow-tools Bash Write Edit
```

On Windows the eval runner cannot sandbox a shell, so it refuses every run that grants `Bash`.
Use `--allow-tools Write Edit` there; the cases do not need a shell, but the skill then cannot run
`ui-check` itself and says so.

These are real, billed model runs: each case runs 3 times with the plugin and 3 times without it.
Add `--case critique-hud` or `--runs 1` to run less. `--max-cost-usd 0` loads every case and runs
nothing, which checks that the suite still parses.

- The target is the repository root, so the CLI finds `evals/` there. `--eval-dir` must stay
  inside the target, so `claude plugin eval ./plugin --eval-dir evals` would look for
  `plugin/evals/` instead.
- Each `case.yaml` names the plugin with `plugins: [../../plugin]`, because the repository root
  holds a marketplace, not a plugin, and the CLI would otherwise run without the plugin.
- `--scaffold` lets each case's `place-files.sh` copy its `files/` folder into the run's working
  directory. Without it the run starts in an empty folder.
- Results go to `evals/results/`.

## How graders see a run

- Report checks use `focus: last_message`. `focus: trace` hands the judge a shortened transcript
  with the middle cut out, which can drop the very edit or finding being graded.
- Checks on a changed file use `focus: {source: file, path: ...}`, which shows its final content.
  `files` lists only files created during the run, never edits to the fixture, so it cannot see a
  rewritten `SprintButton.luau`.
- "Must not edit" checks are `tool_used` graders with `min: 0`, `max: 0`, `arm: both`.

## Fixture

Each case keeps its own copy of the fixture in `files/`, the layout the case format expects for
input files. The three copies are identical; after changing one, copy it to the others and check:

```
diff -r evals/critique-hud/files evals/fix-sprint-button/files
diff -r evals/critique-hud/files evals/shape-death-screen/files
```

Keep the fixture free of comments that point at its problems: the run under test reads every
file. This list is for graders and maintainers only.

### Planted issues

Paths are under `src/client/`.

| Issue | Where |
|---|---|
| Legacy fonts | `UI/SprintButton.luau:55` GothamBold, `UI/KillFeed.luau:69` Gotham, `UI/RoundTimer.luau:30` GothamBlack |
| `TouchEnabled` used for layout and visibility | `UI/Hud.luau:16` (compact layout), `UI/SprintButton.luau:48` (shows the button) |
| Toggle state by color only | `UI/SprintButton.luau:15-16, 52`: on and off change only `BackgroundColor3`; the label stays "Sprint" |
| Label contrast below 4.5:1 on its fill | `UI/SprintButton.luau:57`: white text on the on fill 255,170,0 (1.9:1) and the off fill 120,120,120 (4.4:1) |
| `TextScaled` with no `UITextSizeConstraint` | `UI/SprintButton.luau:58`, `UI/Vitals.luau:112` (ammo counter) |
| Legacy text stroke | `UI/SprintButton.luau:59`, `UI/KillFeed.luau:74-75` |
| Touch buttons under 44 px | `UI/TouchLayout.luau:4` `BUTTON_SIZE = 40`, used by Dash and Sprint |
| No gamepad path for an action | `UI/DashButton.luau:33` binds only `KeyCode.Q`, `UI/SprintButton.luau:35` only `KeyCode.LeftShift`; the touch buttons show only for touch |
| Raw `Color3` outside the theme module | `UI/SprintButton.luau:15-16, 57`, `UI/RoundTimer.luau:28, 32`, `UI/KillFeed.luau:72, 74`, inline hex in `UI/KillFeed.luau:71` |
| HUD element in the top-left topbar area | `UI/RoundTimer.luau:26` at offset 16, 12, with safe-area insets off at `UI/Hud.luau:20` (`ScreenInsets = None`) |

### Reference points (not issues)

| What | Where |
|---|---|
| The visual treatment Sprint should match | `UI/DashButton.luau`: Builder Sans bold from `UI/Theme.luau`, round `UICorner`, `UIStroke`, `PreferredInput`, label changes to a countdown on cooldown, contrast 5.9:1 ready and 7.0:1 on cooldown |
| Sprint's mechanism to keep | `Remotes.SetSprinting` and the player's `Sprinting` attribute; position from `TouchLayout.position("sprint")` |
| The existing death effect | `Effects/DeathEffect.luau`: the world desaturates over 0.4 s through a `ColorCorrectionEffect` in Lighting and is restored on respawn |
| Killer names | the `KillFeed` remote already sends killer and victim names; the word on screen is "eliminated" |
| Theme module | `UI/Theme.luau` holds color, font, text size and spacing tokens |

The fixture passes `stylua --check` with its own `stylua.toml`, `selene` with `std = "roblox"`,
and `luau-lsp analyze` when the React packages are installed.
