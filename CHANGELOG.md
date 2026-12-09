# Changelog

All notable changes to this project are recorded here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and the project uses
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.1.0] - 2026-12-09

### Added

- The `roblox-ui-design` skill, a Roblox port of Impeccable 4.13.1, with 15 commands: `shape`,
  `critique`, `polish`, `layout`, `typeset`, `colorize`, `clarify`, `animate`, `adapt`, `onboard`,
  `distill`, `quieter`, `bolder`, `delight` and `document`.
- `document`, which reads a project's UI code and writes `DESIGN.md` (and `.ui-check`) from
  `templates/DESIGN.md`.
- The read-only `roblox-ui-reviewer` agent for independent critiques and finish reviews.
- `ui-check.sh`, a lint for Luau UI code with seven rules (`legacy-font`, `text-scaled`,
  `raw-color`, `touch-enabled`, `text-stroke`, `border-pixel`, `legacy-wait`), allow comments and
  a `.ui-check` config file.
- A PostToolUse hook that runs `ui-check` on edited Luau UI files. Off with `hook = off` in
  `.ui-check` or `ROBLOX_UI_DESIGN_HOOK=0`.
- Eval cases under `evals/`, tests for `ui-check` and the hook under `tests/`, and CI on Linux,
  macOS and Windows.

[Unreleased]: https://github.com/Lordgrimz/roblox-ui-design/compare/v0.1.0...HEAD
[0.1.0]: https://github.com/Lordgrimz/roblox-ui-design/releases/tag/v0.1.0
