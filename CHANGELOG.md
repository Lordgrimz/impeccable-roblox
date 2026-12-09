# Changelog

All notable changes to this project are recorded here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and the project uses
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.3.0] - 2026-12-09

The rules now come from Roblox's own guidance and game-UX research instead of Impeccable's web
taste. In an A/B test, UI built without the plugin was judged better: it fit a Roblox screen and
suited kids, while the plugin turned a battle pass into a subway map and offers into paper
tickets. Roblox's docs point the other way from the web defaults: "It's more important for your UI
to be legible than aesthetically pleasing", follow your genre's conventions, keep screens visual
for young players, and use bright color for what matters. Among age-checked daily users, 35% are
under 13 and 38% are 13 to 17. The test for every rule is now: the screen fits a Roblox game and
suits kids. The sources (Roblox's game-design, monetization, season-pass, onboarding and
accessibility pages, the Xbox Accessibility Guidelines, Microsoft's TV guidance, NN/g's studies of
children, and Kao's 2020 study of game juice) are listed in
[roblox-conventions.md](plugin/skills/impeccable-roblox/reference/roblox-conventions.md#sources).

### Added

- `reference/roblox-conventions.md`, the Roblox baseline: the test (including the nine-year-old
  test), the conventions players know (the red X close, gray disabled, a lock icon for locked, red
  unaffordable prices, the Robux icon, the premium stripe, rarity colors with words), Roblox's
  battle pass pattern, offers and event banners, purchase honesty, feedback and reward moments,
  numbers with sources, and the Roblox look's fashions (allowed, never required, never refused).
  It is read before `shape`, `critique` and any new surface.
- Numbers with sources: touch targets (9 by 9 mm, 44 px floor), text floors (18 on phone and PC, 26
  at 1080p on console, nothing below 14), TV density and the 6-press rule, 5 to 6 controls on a
  phone, the season pass size. `adapt` has a Numbers table.
- Purchase honesty: fake or restarting timers and sales, pressure copy, and Buy next to or styled
  like Close, Claim or Play are bans, and Roblox's replacement wording ("Open Shop", "View Item",
  "See Price") is in `clarify`. `critique` ranks these P0.
- The kid persona in `critique` (Jordan, nine, on a phone), the convention check and the purchase
  honesty check in `critique`, `polish` and the reviewer agent.
- Visual-first teaching in `onboard`, from Roblox's onboarding-techniques page: arrows, outlines,
  dimmed backgrounds and trails; a hint stays until the step is done; timers only for stuck
  players; teaching spread across sessions.
- Two eval cases: `shape-live-ops-banners` (an event banner and a Starter Pack offer, planned) and
  `critique-starter-pack` (a planted offer with pressure copy, a restarting timer, Buy styled like
  Close, a paragraph of copy, low contrast, a thin font and a tiny close button).

### Changed

- Core principles follow seven rules: convention first, theme second; legible over pretty; pictures
  before words; bright where it matters; loud, clear feedback; honest purchase UI for minors; the
  kid test. The screen's job sentence now names who plays (age range) and on what screen.
- `shape` starts from the genre's Roblox baseline and dresses it from the game's world (palette,
  icons, title font, one signature detail). Its directions are dressings of the same structure, and
  the plain genre standard is a real option.
- The craft floor drops its refusals of thick outlines, bubbly fonts, gradient buttons, drop
  shadows, glow and the short tag above a heading, and refuses a theme that replaces a known
  structure, thin fonts, paragraphs on game screens and hover-only explanations instead.
- `colorize`, `quieter`, `bolder` and `distill` put saturated color and size on what matters and
  allow depth (strokes, highlights, gradients, shadows) in moderation, in place of neutral
  restraint. `typeset` allows a heavy display face for titles and sets text floors per device.
- `animate` asks for a pressed state on every control (about 0.95 scale, with sound where the
  project has UI sounds), count-ups, and staged, skippable reward moments at medium juice, in place
  of one authored moment per surface. Reduced motion keeps the meaning. `delight` covers reward
  celebrations.
- `clarify` writes for young players: one-to-three-word labels with icons, numbers with pictures,
  and device-neutral verbs.
- `critique`'s heuristic 8 is now "Readable at a glance, conventions kept", and its specificity
  verdict is now a convention verdict.

Kept from 0.2.0: proof by screenshots on phone, PC and console, computed contrast ratios, never
color alone, safe insets, input parity, the player's settings, server truth, Builder Sans for body
text, `ui-check` and the four modes.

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

[Unreleased]: https://github.com/Lordgrimz/impeccable-roblox/compare/v0.3.0...HEAD
[0.3.0]: https://github.com/Lordgrimz/impeccable-roblox/compare/v0.2.0...v0.3.0
[0.2.0]: https://github.com/Lordgrimz/impeccable-roblox/compare/v0.1.2...v0.2.0
[0.1.2]: https://github.com/Lordgrimz/impeccable-roblox/compare/v0.1.1...v0.1.2
[0.1.1]: https://github.com/Lordgrimz/impeccable-roblox/compare/v0.1.0...v0.1.1
[0.1.0]: https://github.com/Lordgrimz/impeccable-roblox/releases/tag/v0.1.0
