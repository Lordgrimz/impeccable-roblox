---
name: impeccable-roblox
description: "Design judgment and proof for Roblox game UI that fits a Roblox game and suits its young players, starting from the conventions players already know: the HUD (health, cooldowns, timers, currency, touch buttons), menus, shops, battle passes, offers, tutorials, death and round-end screens, and in-world UI (nameplates, SurfaceGui signs). 15 commands shape, critique, polish, lay out, typeset, colorize, clarify, animate, adapt, onboard, distill, quiet, embolden, delight and document a screen, with a craft floor read before every UI edit, a lint script, and screenshot proof on phone, PC and console and at the largest text size. Use whenever a Roblox request is about how UI looks or feels: design, redesign, layout, polish, critique, colours, fonts, text size, icons, UI motion, mobile or console layout, touch or gamepad UI, or the UI looks bad, amateur, generic, cluttered or hard to read. Works for React-Lua, Fusion, Vide, plain Instance code and Studio-built UI."
user-invocable: true
argument-hint: "[shape|critique|polish|layout|typeset|colorize|clarify|animate|adapt|onboard|distill|quieter|bolder|delight|document] [surface]"
license: Apache-2.0
version: 0.3.0
---

# Roblox UI design

What good UI looks like in a Roblox game, and how to prove a change got there. The examples use
React-Lua, the most common typed approach; the judgment holds the same for plain Instance code,
Fusion, Vide and UI built in Studio. Translate the snippet, keep the rule.

This skill decides what good looks like and how to check it. How to write the UI code, keep
per-frame loops cheap and run playtests comes from the project's own UI-code, performance or
testing guidance if it has any.

## Core principles

Every rule serves one test: **the screen fits a Roblox game and suits kids.** Most age-checked
Roblox players are under 18, and most play on phones. The baseline players know, the numbers and
the sources are in [reference/roblox-conventions.md](reference/roblox-conventions.md).

- **Name the screen's job first.** Who plays (age range), on what screen, in which moment of the
  round, and what they must read or do within a second or two. Colours and fonts come after that
  sentence. The kid test: a nine-year-old on a phone knows within seconds what the screen is and
  what to press.
- **Convention first, theme second.** Start from what players of this genre already know: the red X
  in the corner, gray for disabled, a lock and a word for locked, the price in red when the player
  cannot afford it. The game's world dresses that baseline with its palette, icon style, title font
  and one signature detail. A theme never replaces a known structure: a battle pass stays a track
  of reward cards, a shop a grid of items with prices, an offer a card with the item, price and Buy.
- **Legible over pretty.** Roblox's own rule: "It's more important for your UI to be legible than
  aesthetically pleasing." Text over the world or over art sits on a contrasting backing or has a
  `UIStroke`. No thin or decorative fonts. Check it over the brightest and the darkest parts of the
  world.
- **Pictures before words.** Many players are young and skip reading. Icons with one-to-three-word
  labels, the item or reward itself on screen, and every number next to a picture ("500" with a
  coin icon). No paragraphs on a game screen; teach with arrows, outlines and dimming.
- **Bright where it matters.** Saturated colour and bigger size go on the primary action, rewards,
  rarity and currency; muted tones on the rest. Depth from strokes, highlights, gradients and
  shadows is welcome. One thing per screen is loudest.
- **Loud, clear feedback.** Every press shows (about 0.95 scale, and a sound where the project has
  UI sounds). Rewards, purchases and level-ups are staged moments the player can skip. Medium juice,
  not none and not extreme. Nothing idles behind text, and reduced motion keeps the meaning.
- **Honest purchase UI.** No fake or restarting timers, no pressure copy, the price on the Buy
  button, and Buy never next to or styled like Claim, Close or Play. These are bans (see
  [purchase honesty](reference/roblox-conventions.md#purchase-honesty)).
- **Finish the job.** No half states, no placeholder copy, no "style it later".
- **Scale ambition to the mode** (below). The HUD is readable at a glance and out of the way.
  Persuade and Experience surfaces are big, bright and celebratory, within the conventions.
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
| **Persuade** | main menu, shop, battle pass, Robux offers, event banners, game pass screens | the player sees the item and its price and acts; big, bright and honest |
| **Read** | tutorial, help, rules, settings, patch notes | the player understands; pictures, structure and plain words first |
| **Experience** | death screen, round end, level up, rare drop reveal, reward claim | the moment leads: staged and skippable, celebratory when it is a win; UI never hides it |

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
4. Load the command's reference from the table below. For `shape`, `critique` or any new surface,
   read [reference/roblox-conventions.md](reference/roblox-conventions.md) first.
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

Always-on references: [reference/roblox-conventions.md](reference/roblox-conventions.md) (before
`shape`, `critique` and any new surface), [reference/craft-floor.md](reference/craft-floor.md)
(before every edit) and [reference/world-ui.md](reference/world-ui.md) (any SurfaceGui or
BillboardGui).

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
BillboardGui), Roblox's game-design docs (ui-ux-design, design-for-roblox, monetization,
season-pass-design, onboarding-techniques, accessibility), the Xbox Accessibility Guidelines and
Roblox's `rbx-device-simulator-lua` skill. Full list in
[reference/roblox-conventions.md](reference/roblox-conventions.md#sources).
