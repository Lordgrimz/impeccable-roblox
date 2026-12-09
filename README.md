# impeccable-roblox

A Claude Code plugin that gives an AI coding agent design judgment for Roblox game UI: the HUD,
menus, shops, tutorials, death and round-end screens, and in-world UI. It adds one skill with 15
commands, a read-only UI reviewer agent, and `ui-check`, a lint script for Luau UI code.

It is an unofficial Roblox port of [Impeccable](https://github.com/pbakaus/impeccable) by Paul
Bakaus. The name says where the design judgment comes from; the plugin is not made, endorsed or
sponsored by the Impeccable project or by Roblox Corporation. Before 0.2.0 it was called
`roblox-ui-design`. Since 0.3.0 its rules come from Roblox's own design guidance and game-UX
research rather than Impeccable's web taste (see [CHANGELOG.md](CHANGELOG.md)).

## What good looks like

A good screen **fits a Roblox game and suits kids.** Nearly three in four of Roblox's age-checked
daily users are under 18, and most players are on phones, so the skill starts from what players already know from other Roblox games (a red X to
close, a shop grid with prices, a battle pass track of reward cards) and dresses it in the game's
own palette, icons and title font. Text is legible over the world, pictures and short labels come
before sentences, bright color goes on the one thing that matters, every press gets clear feedback,
and purchase screens never push. The check: hand the screen to a nine-year-old on a phone, and
within seconds they know what it is and what to press. The conventions, numbers and sources are in
[roblox-conventions.md](plugin/skills/impeccable-roblox/reference/roblox-conventions.md).

## With and without the plugin

![A Starter Pack popup on a phone, three times: the original, the version polished with impeccable-roblox, and the version polished without it](docs/with-without-starter-pack.jpg)

Both runs used the same model and the same request: *"polish the starter pack popup so its ready
to ship. most of our players are kids on phones"*. The results were rendered in a Studio playtest
on a simulated iPhone. Both runs removed the fake timer and the pressure copy. With the plugin, Buy
shows the price and the Robux icon, a red X sits in the corner, and the card fits the screen.
Without it, Buy has no price, and the card runs off the bottom of the screen and up under the
Roblox buttons. That is one run each; the [eval scores](#evals) average three runs per case.

## Install

Claude Code:

```
/plugin marketplace add Lordgrimz/impeccable-roblox
/plugin install impeccable-roblox@impeccable-roblox
```

Other agents (Codex, Cursor and others that read skills): copy the folder
`plugin/skills/impeccable-roblox` into the agent's skills folder. The skill works without the
plugin's hook and reviewer agent.

## Use

There are six ways to use it:

- **Ask in plain words.** Claude loads the skill on its own when a request is about how game UI
  looks or feels, such as "add a shop where players spend coins on trails". It plans the screen,
  then builds it to the skill's rules.
- **Run a command**, such as `/impeccable-roblox critique src/client/UI/Shop.luau`. The commands
  are listed below.
- **Ask the `roblox-ui-reviewer` agent for a second opinion**, for example "have
  roblox-ui-reviewer check the shop". It scores one surface and ranks findings with file:line
  evidence, and it never edits. `critique` also calls it.
- **Let the [hook](#hook) catch slips.** It checks each UI file Claude edits and hands the
  findings back.
- **Run [ui-check](#ui-check)** yourself or in CI.
- **Record the look** with `/impeccable-roblox document`. It writes `DESIGN.md` and `.ui-check`,
  so later work matches.

The commands:

```
/impeccable-roblox <command> [surface]
```

With no command, the skill suggests two or three commands based on what it sees in the project.
The examples in the skill use React-Lua; the judgment holds for Fusion, Vide, plain Instance code
and UI built in Studio.

| Command | What it does |
|---|---|
| `shape` | Plans a surface or a new look before code: its job, mode, brief, and mock-ups you pick from |
| `critique` | Scored design review with findings ranked P0 to P3 |
| `polish` | Final pass: drift from `DESIGN.md`, every state, edge cases, finish |
| `layout` | Spacing, alignment, layout owners, visual hierarchy |
| `typeset` | Fonts, type scale, text sizing and fitting |
| `colorize` | Bright colour where it matters, state colour, contrast over the 3D world |
| `clarify` | Short labels, messages and honest purchase copy in the game's own terms |
| `animate` | Press feedback, staged reward moments, motion that carries state; reduced motion |
| `adapt` | Phone, tablet, PC and console; touch, gamepad and keyboard; the capture set |
| `onboard` | First-run teaching, empty states, the first round |
| `distill` | Strips a surface to what the player needs |
| `quieter` | Tones down loud, busy or tiring UI |
| `bolder` | Pushes safe or bland UI further |
| `delight` | Personality and memorable touches |
| `document` | Reads the UI code and writes `DESIGN.md` (and `.ui-check`) recording the current look |

## Project files

All are optional. The skill works without them and says when one is missing.

| File | What it does |
|---|---|
| `DESIGN.md` (project root) | The game's UI direction, tokens and per-surface notes. `document` writes it from the current UI code, recording the current look as the incumbent that later changes extend. |
| `GLOSSARY.md` or `CONTEXT.md` | The game's player-facing terms. The skill uses them exactly in UI copy and findings. Without one, the words the game already shows players are the standard. |
| `.ui-check` | Configures `ui-check` and the hook (below). `document` writes it when the UI folders are clear. |

`.ui-check` format (`key = value`, `#` starts a comment, paths relative to the file):

```
paths = src/client/UI src/client/Hooks
theme = src/client/UI/Theme.luau
hook = on            # off disables the PostToolUse hook for this project
```

## ui-check

```
bash <path-to-this-repo>/plugin/skills/impeccable-roblox/scripts/ui-check.sh [--config FILE] [--theme FILE]... [PATH...]
```

The skill runs it for you. To run it by hand, use a clone of this repository and run it with your
game's project root as the current folder. With no paths it scans the `paths` in `.ui-check`. With no config it
scans `src/` (or the current folder) and reports only files that look like UI code. It skips
`*.spec.luau` files and the `Packages`, `ServerPackages`, `DevPackages` and `_Index` folders. It
prints one finding per line as `path:line: rule: message` and exits 0 when clean, 1 on findings and
64 on bad usage. It needs only bash, awk, grep and sed (Git Bash on Windows works).

| Rule | Flags | Use instead |
|---|---|---|
| `legacy-font` | `Enum.Font.Gotham*`, `Enum.Font.Arial*` | Builder Sans |
| `text-scaled` | `TextScaled = true` | a fixed `TextSize` from the type scale (world UI may allow it) |
| `raw-color` | `Color3.fromRGB`, `.new`, `.fromHex`, `.fromHSV` outside the theme module | a colour from the theme module |
| `rich-color` | a literal colour in rich-text markup (`<font color="#ff0000">`, `rgb(...)`) outside the theme module | a tag built from a theme colour with `Color3:ToHex()` |
| `touch-enabled` | `TouchEnabled` | `UserInputService.PreferredInput` |
| `text-stroke` | `TextStrokeTransparency`, `TextStrokeColor3` | a `UIStroke` child |
| `border-pixel` | `BorderSizePixel` above 0 | a `UIStroke` child |
| `legacy-wait` | bare `wait(`, `spawn(`, `delay(` | `task.wait`, `task.spawn`, `task.delay` |

To allow a permanent exception, put `-- ui-check: allow <rule> <reason>` at the end of the line or
on a comment line just above it. Do not use it for a fix you mean to make later.

## Hook

In Claude Code, the plugin runs `ui-check` after each `Edit`, `Write` or `MultiEdit` of a `.luau` or
`.lua` file that is inside the `.ui-check` paths (or, with no `paths` set, that looks like UI code).
Findings go back to Claude so it can fix them in the same turn. The hook never blocks an edit, and
it stays silent when something it needs is missing.

For example, after Claude writes a coins label with a Gotham font, `TextScaled` and a raw colour,
it gets this back:

```
ui-check found UI convention issues in CoinsLabel.luau (impeccable-roblox):
CoinsLabel.luau:12: legacy-font: Gotham/Arial font: use Builder Sans (Enum.Font.BuilderSans, BuilderSansBold, BuilderSansExtraBold, or Font.fromEnum)
CoinsLabel.luau:13: text-scaled: TextScaled ignores the player PreferredTextSize setting: use a fixed TextSize from the type scale (world UI may allow it with a comment)
CoinsLabel.luau:14: raw-color: raw color: read it from the theme module
Fix them, or mark a permanent exception with "-- ui-check: allow <rule> <reason>".
```

Turn it off for one project with `hook = off` in `.ui-check`, or everywhere by setting the
environment variable `IMPECCABLE_ROBLOX_HOOK=0`.

## Screenshots need Roblox Studio's MCP server

The proof step takes a capture set (phone, PC, console and the largest text size) in a Studio
playtest. That needs Roblox Studio's built-in MCP server connected to your agent
([Roblox docs](https://create.roblox.com/docs/studio/mcp)). Without it, the skill still works and
says that the capture set was not taken.

## Evals

The `evals/` folder holds five eval cases with a small fixture project. From the repository root:

```
claude plugin eval . --scaffold --allow-tools Bash Write Edit
```

These are billed model runs. On Windows, use `--allow-tools Write Edit` (the eval runner cannot
sandbox a shell there). See [evals/README.md](evals/README.md) for cheaper options and how the cases
are built.

Results for 0.3.0, with three runs per arm. A score is the share of a case's checks that a run
passed, averaged over the runs.

| Case | With the plugin | Without |
|---|---|---|
| critique-hud | 0.92 | 0.47 |
| fix-sprint-button | 0.93 | 0.74 |
| shape-live-ops-banners | 0.88 | 0.58 |
| shape-death-screen | 0.81 | 0.67 |
| critique-starter-pack | 0.89 | 0.89 |
| **Mean** | **0.88** | **0.67** |

critique-starter-pack does not separate the two arms yet: without the plugin, Claude already finds
most of the problems planted there. A run with the plugin costs about twice as much ($0.42 against
$0.22 on average) and takes about a third longer, because it reads the rules and checks its own work.

## Development

See [CONTRIBUTING.md](CONTRIBUTING.md). `bash tests/run.sh` tests `ui-check` and the hook.

## Credits and license

Based on [Impeccable](https://github.com/pbakaus/impeccable) 4.13.1 (Apache-2.0),
which credits its start to Anthropic's `frontend-design` skill. Roblox facts were checked against
[Roblox Creator Docs](https://create.roblox.com/docs); the few that no docs page confirms are marked
unverified in the text.

Licensed under the Apache License 2.0: see [LICENSE](LICENSE). Attribution and the list of changed
files are in [NOTICE.md](NOTICE.md).
