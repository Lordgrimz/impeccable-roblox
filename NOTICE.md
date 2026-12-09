# Notice

impeccable-roblox
Copyright 2026 Lordgrimz

Licensed under the Apache License, Version 2.0 (see `LICENSE`).

## Impeccable

The skill in `plugin/skills/impeccable-roblox/` and the agent in `plugin/agents/` are a Roblox port
of **Impeccable** version 4.13.1.

- Upstream: https://github.com/pbakaus/impeccable
- Copyright 2025 Paul Bakaus
- License: Apache License 2.0, the same text as `LICENSE` in this repository
- Upstream credits its start to Anthropic's `frontend-design` skill
  (https://github.com/anthropics/skills/tree/main/skills/frontend-design).

## What was changed

Every adapted file was modified. The port keeps Impeccable's design judgment and replaces its web
mechanisms (browser, DOM, CSS, HTML, Playwright, the `impeccable` launcher and CLI, its detector,
live mode, screenshot and font-fetch verbs, SVG icons, rem and em units, PRODUCT.md, surface brief
files, the `.impeccable/` folder) with Roblox equivalents: React-Lua and other Luau UI code, Roblox
GUI instances and services, the `ui-check` script and its hook, Roblox Studio's MCP server and
Device Simulator, `DESIGN.md`, the project's glossary and `.ui-check`. Commands were dropped or
merged, and game surfaces (the in-round HUD, in-world UI) were added. Nothing here calls Impeccable
at runtime.

## Which upstream files each file adapts

Paths here are relative to `plugin/skills/impeccable-roblox/` unless they start with `plugin/`.
Upstream paths are relative to `skills/impeccable/` in Impeccable 4.13.1 unless they start with
`agents/`.

| File here | Adapts |
|---|---|
| `SKILL.md` | `SKILL.md`, `reference/routing.md`, `reference/mode-operate.md`, `reference/mode-persuade.md`, `reference/mode-read.md`, `reference/operate.md` |
| `reference/craft-floor.md` | `reference/craft-floor.md`, `reference/operate.md` |
| `reference/critique.md` | `reference/critique.md`, `reference/critique-rubric.md`, `agents/impeccable-finish-reviewer.md` |
| `reference/shape.md` | `reference/shape.md`, `reference/new-work.md`, `reference/new-work-world.md`, `reference/component-review.md` |
| `reference/polish.md` | `reference/polish.md`, `reference/harden.md` |
| `reference/adapt.md` | `reference/adapt.md`, `reference/adapt.native.md` |
| `reference/animate.md` | `reference/animate.md`, `agents/impeccable-motion-reviewer.md` |
| `reference/document.md` | `reference/document.md` |
| `reference/world-ui.md` | no single upstream file; uses the craft floor and Operate guidance above |
| `plugin/agents/roblox-ui-reviewer.md` | `agents/impeccable-finish-reviewer.md` |
| `templates/DESIGN.md` | new; no upstream file |
| `scripts/ui-check.sh`, `scripts/ui-check-hook.sh` | new; no upstream file |

The other reference files (`layout.md`, `typeset.md`, `colorize.md`, `clarify.md`, `onboard.md`,
`distill.md`, `quieter.md`, `bolder.md`, `delight.md`) adapt the upstream `reference/` file of the
same name, modified in the same way.

Upstream's own third-party notices (platform design references, browser extension fonts and consent
rules) cover files this port does not use.

## Not affiliated

This project is not affiliated with, endorsed by or sponsored by Roblox Corporation or the
Impeccable project. Roblox is a trademark of Roblox Corporation.
