# Changelog

All notable changes to this project are recorded here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and the project uses
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.2.0] - 2026-12-09

### Changed

- Renamed from `roblox-ui-design` to `impeccable-roblox`, so the name says it is a port of
  Impeccable: the GitHub repository, the marketplace, the plugin, the skill and its command
  (`/impeccable-roblox`). Reinstall with `/plugin marketplace add Lordgrimz/impeccable-roblox` and
  `/plugin install impeccable-roblox@impeccable-roblox`. The reviewer agent is now
  `impeccable-roblox:roblox-ui-reviewer`.
- The hook's off switch is now the environment variable `IMPECCABLE_ROBLOX_HOOK=0`
  (`hook = off` in `.ui-check` is unchanged).

## [0.1.2] - 2026-12-09

### Added

- `ui-check` rule `rich-color`: a literal colour in rich-text markup (`<font color="#ff0000">`,
  `rgb(...)`, also `<stroke>` and `<mark>`) outside the theme module. Tags built with
  `Color3:ToHex()` pass.
- The layout probe in `adapt.md` reports `TV-EDGE` on the console capture: text or a button within
  5% of a screen edge, where a TV can crop it.

### Fixed

- `shape` briefs now design for the three player settings in the Roblox menu: text size
  (`PreferredTextSize`), reduced motion (`ReducedMotionEnabled`) and background transparency
  (`PreferredTransparency`), with how to test each. Plans missed text size in every eval run.
- The job sentence in `shape` now carries a deadline ("within a second of dying, the player can
  name their killer"), and a short brief keeps it.
- When `ui-check` cannot run (no shell), the craft floor, `critique` and the proof list now apply
  its rules by search instead of leaving the mechanical findings out. Eval critiques had dropped
  the Gotham, `TouchEnabled` and text-size findings when the script could not run.

## [0.1.1] - 2026-12-09

### Fixed

- The layout probe in `adapt.md` skips Roblox's own ScreenGuis (`TouchGui`, `Chat`, `BubbleChat`,
  `Freecam`). On phones the touch thumbstick frame always reported a false `OFFSCREEN` finding.
- Any change to a text or fill colour now has its contrast ratio computed per state and stated in
  the report (craft floor and the proof list in `SKILL.md`).
- `shape` no longer treats a look found only in the code as chosen: it names that look and leaves
  keeping it or exploring new directions to the user. Its brief now says what a gamepad selects
  first, or why nothing is selectable.
- Eval graders judge the evidence they need: the final report (`last_message`), the final file
  (`{source: file, path}`), or a `tool_used` check for "must not edit". Before, judges saw a
  transcript with its middle cut out, and the "changed no files" checks could not fail.
- The docs give the Windows eval command: the eval runner cannot sandbox a shell there, so use
  `--allow-tools Write Edit`.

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

[Unreleased]: https://github.com/Lordgrimz/impeccable-roblox/compare/v0.2.0...HEAD
[0.2.0]: https://github.com/Lordgrimz/impeccable-roblox/compare/v0.1.2...v0.2.0
[0.1.2]: https://github.com/Lordgrimz/impeccable-roblox/compare/v0.1.1...v0.1.2
[0.1.1]: https://github.com/Lordgrimz/impeccable-roblox/compare/v0.1.0...v0.1.1
[0.1.0]: https://github.com/Lordgrimz/impeccable-roblox/releases/tag/v0.1.0
