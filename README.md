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

## Development

See [CONTRIBUTING.md](CONTRIBUTING.md). `bash tests/run.sh` tests `ui-check` and the hook.

## Credits and license

Based on [Impeccable](https://github.com/pbakaus/impeccable) 4.13.1 (Apache-2.0),
which credits its start to Anthropic's `frontend-design` skill. Roblox facts were checked against
[Roblox Creator Docs](https://create.roblox.com/docs); the few that no docs page confirms are marked
unverified in the text.

Licensed under the Apache License 2.0: see [LICENSE](LICENSE). Attribution and the list of changed
files are in [NOTICE.md](NOTICE.md).
