---
name: impeccable-roblox
description: "Design judgment and proof for Roblox game UI: the HUD (health bar, cooldowns, round timer, currency, kill feed, minimap, touch buttons), menus, shops, tutorials, death and round-end screens, and in-world UI (BillboardGui nameplates, SurfaceGui signs). 15 commands shape, critique, polish, lay out, typeset, colorize, clarify, animate, adapt, onboard, distill, quiet, embolden, delight and document a screen, with a craft floor read before every UI edit, a lint script, and screenshot proof at phone, PC and console sizes and the largest text size. Use whenever a Roblox request is about how UI looks or feels: design, redesign, layout, spacing, polish, critique, review, colours, fonts, text size, icons, UI motion, mobile, tablet or console layout, touch or gamepad UI, or someone says the UI looks bad, amateur, generic or cluttered or is hard to read. Works for React-Lua, Fusion, Vide, plain Instance code and Studio-built UI."
user-invocable: true
argument-hint: "[shape|critique|polish|layout|typeset|colorize|clarify|animate|adapt|onboard|distill|quieter|bolder|delight|document] [surface]"
license: Apache-2.0
version: 0.2.0
---

# Roblox UI design

What good UI looks like in a Roblox game, and how to prove a change got there. The examples use
React-Lua, the most common typed approach; the judgment holds the same for plain Instance code,
Fusion, Vide and UI built in Studio. Translate the snippet, keep the rule.

This skill decides what good looks like and how to check it. How to write the UI code, keep
per-frame loops cheap and run playtests comes from the project's own UI-code, performance or
testing guidance if it has any.

## Core principles

- **Name the screen's job first.** Who looks at it, in which moment of the round, and what they
  must read or do within a second or two. Colours and fonts come after that sentence.
- **Finish the job.** No half states, no placeholder copy, no "style it later".
- **Scale ambition to the mode** (below). On the HUD, ambition is precision and restraint. On menus,
  the shop and dramatic moments, commit to a point of view.
- **Refinement preserves; redesign replaces.** A refinement keeps the current look, copy and
  behaviour outside its scope. A redesign keeps the game's rules and copy, treats the old look as
  evidence, and goes through `shape`. Never split the difference by polishing a look you mean to drop.
- **Server truth on screen.** UI shows what the server decided (attributes, remote answers). It never
  shows a result before the server confirms it.
- **Look at the result.** Verify at the sizes the game ships at, in one batched capture pass per
  device, and fix what one look shows before looking again.

## Modes

The mode names what success looks like on a surface. Pick it per surface, not per game.

| Mode | Typical surfaces | What wins |
|---|---|---|
| **Operate** | the in-round HUD: health bar, ammo or ability cooldowns, round timer, currency counter, kill feed, minimap, touch ability buttons (Sprint, Dash, Jump) | speed and readability over style; the player is playing, not looking at UI |
| **Persuade** | main menu, shop, Robux offers, game pass screens | the player decides and acts; the design is the pitch |
| **Read** | tutorial, help, rules, settings, patch notes | the player understands; structure and plain words first |
| **Experience** | death screen, round end, level up, rare drop reveal | the moment leads; UI gets out of the way |

In-world UI (overhead nameplates and health bars, SurfaceGui signs, shop kiosks, custom interaction
prompts) is not a fifth mode. It serves the surface it belongs to and follows
[reference/world-ui.md](reference/world-ui.md).

## Setup

1. **DESIGN.md** at the project root, if present: the direction, the token table and the section
   for the surface you touch. If it records the look as incumbent, refinements extend it and a new
   direction is a `shape` run with mock-ups the user picks. Without it, say so once, suggest
   `document`, and for a narrow change treat the neighbouring components as the incumbent look.
2. **The glossary**, if the project has one (`GLOSSARY.md`, `CONTEXT.md`). Use its player-facing
   terms exactly in UI copy, comments and findings. Without one, the words the game already shows
   players are the standard.
3. **`.ui-check`**, if present: it names the UI folders (`paths`) and the theme module (`theme`).
   Without it, find the UI folders yourself; `document` can write the file.
4. Load the command's reference from the table below.
5. Read [reference/craft-floor.md](reference/craft-floor.md) immediately before any UI edit, even a
   one-line colour change. Skip it for planning-only work.

**Where values live.** With a theme module (for example `Theme.luau`, named by `.ui-check`
`theme`), colour, type and spacing values live there only, and `DESIGN.md` keeps token names, roles
and reasons. Without one, values live in `DESIGN.md` and components copy them from there until a
theme module exists. Roblox's UI Styling (StyleSheet, StyleRule, tokens as attributes, StyleQuery)
is the alternative to a Luau theme table; how it interacts with React-Lua setting the same property
is unverified, so decide it as its own task, not inside a design task.

## Commands

| Command | What it does | Reference |
|---|---|---|
| `shape [surface]` | Plan a surface or a new look before code: job, mode, brief, mock-ups the user picks | [reference/shape.md](reference/shape.md) |
| `critique [surface]` | Scored design review with ranked findings (P0 to P3) | [reference/critique.md](reference/critique.md) |
| `polish [surface]` | Final pass: drift from DESIGN.md, every state, edge cases, finish | [reference/polish.md](reference/polish.md) |
| `layout [surface]` | Spacing, alignment, layout owners, visual hierarchy | [reference/layout.md](reference/layout.md) |
| `typeset [surface]` | Fonts, type scale, text sizing and fitting | [reference/typeset.md](reference/typeset.md) |
| `colorize [surface]` | Purposeful colour, state colour, contrast over the world | [reference/colorize.md](reference/colorize.md) |
| `clarify [surface]` | Labels, messages and UI copy in the game's own terms | [reference/clarify.md](reference/clarify.md) |
| `animate [surface]` | Motion that carries feedback and state; reduced motion | [reference/animate.md](reference/animate.md) |
| `adapt [surface]` | Phone, tablet, PC, console; touch, gamepad, keyboard; the capture set | [reference/adapt.md](reference/adapt.md) |
| `onboard [surface]` | First-run teaching, empty states, the first round | [reference/onboard.md](reference/onboard.md) |
| `distill [surface]` | Strip a surface to what the player needs | [reference/distill.md](reference/distill.md) |
| `quieter [surface]` | Tone down loud, busy or tiring UI | [reference/quieter.md](reference/quieter.md) |
| `bolder [surface]` | Push safe or bland UI further | [reference/bolder.md](reference/bolder.md) |
| `delight [surface]` | Personality and memorable touches | [reference/delight.md](reference/delight.md) |
| `document` | Read the UI code and write `DESIGN.md` (and `.ui-check`) recording the current look | [reference/document.md](reference/document.md) |

Always-on references: [reference/craft-floor.md](reference/craft-floor.md) (before every edit) and
[reference/world-ui.md](reference/world-ui.md) (any SurfaceGui or BillboardGui).

Not covered: UI performance belongs to the project's performance guidance; hardening (empty,
loading, error, disabled states) is part of `polish`.

## Routing

- **No argument:** show a short menu. Lead with two or three picks and a one-line reason each, drawn
  from what you can see: `ui-check` findings (`polish` those files), files in the UI folders changed
  on this branch (`git status`, `git diff --name-only` against the main branch; `polish` them), no
  `DESIGN.md` (`document`), a surface never critiqued (`critique` it), a request for a new look
  (`shape`). Then the table. Never run a command the user did not pick.
- **A named or clearly implied command:** load its reference and follow it. If two fit, ask once.
- **A question about which command to use:** answer it; run nothing.
- **Anything else:** a narrow change to existing UI proceeds as a refinement of the incumbent look. A
  new surface or a new look starts with `shape`.

## Proof

A UI change is done only when all of these hold:

1. `bash "${CLAUDE_SKILL_DIR}/scripts/ui-check.sh" <changed files>`, run from the project root,
   prints no findings, except permanent exceptions marked `-- ui-check: allow <rule> <reason>`
   (never a deferred fix; see [reference/craft-floor.md](reference/craft-floor.md)). Without a
   shell, search for its rules as craft-floor.md describes and say the script did not run.
2. The project's formatter, linter and type checker pass, if it uses them (StyLua, selene,
   luau-lsp).
3. Every text colour you set or changed has its contrast ratio against its fill, per state, computed
   with the function in [reference/colorize.md](reference/colorize.md) and stated in the report
   (4.5:1 for body text, 3:1 for large text and icons).
4. The capture set in [reference/adapt.md](reference/adapt.md#the-capture-set) was taken in a Studio
   playtest through the Roblox Studio MCP server and looked at: phone (Small), PC (Medium), console
   (Large), plus one capture at the largest text size. Without the MCP server, say the capture set
   was not taken. Name anything not captured and why.

The report names what was captured, on which devices, and what stayed unproven.

Sources: a Roblox port of Impeccable 4.13.1 (Apache-2.0; see `NOTICE.md` at the repo root), Roblox
Creator Docs (ScreenGui, GuiService, UserInputService, UIStroke, TextLabel, SurfaceGui,
BillboardGui) and Roblox's `rbx-device-simulator-lua` skill.
