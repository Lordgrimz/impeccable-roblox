# polish

The final pass before shipping: fix drift from the design, finish every state and edge case, and
make the whole path consistent. Polish refines; it never sneaks in a redesign.

## When to use

- A surface works but looks or feels unfinished.
- After a `critique`, to close its findings.
- Before a release, over everything a player can reach.
- When `ui-check` reports findings.
- If the concept itself is wrong, say so and recommend `shape` or `bolder` instead.

## Steps

### 1. Establish the system

Read `DESIGN.md` and the theme module if the project has them, the glossary if any, the
neighbouring components and any shared layout module (a touch-layout module, for example). Without
`DESIGN.md`, the neighbouring components are the system. Classify each drift before fixing it:

- **missing token:** the system needs a reusable value it does not have;
- **one-off:** a shared component or pattern should replace a local copy;
- **conceptual mismatch:** the flow or hierarchy differs from comparable surfaces;
- **local defect:** simply unfinished or inconsistent.

Fix at the narrowest correct level. Ask when a system rule cannot be inferred.

### 2. Gather evidence

Play the surface yourself in the capture set from [adapt.md](adapt.md#the-capture-set), in every
state a player meets. If a `critique` ran in this conversation, take its P0 and P1 findings as
input, and still do your own pass.

### 3. Triage, in this order

1. Broken or blocked tasks, misleading state, unreachable controls, dishonest purchase UI.
2. Missing empty, loading, error, locked and success states.
3. Flow, hierarchy, device and design-system drift.
4. Visual and motion inconsistencies.
5. Code cleanup.

Do not perfect one corner while the rest sits below the same bar.

### 4. Polish the whole path

- **Flow and hierarchy.** Same terms, same patterns as neighbouring surfaces; the main task and the
  current state obvious without flattening everything to equal weight.
- **Layout and type.** Spacing from one scale; optical as well as numeric alignment; same-role text
  looks the same everywhere; every device in the capture set, not only the one on screen.
- **Colour and icons.** Tokens, stable colour meanings, contrast in every state, one icon family.
- **Interaction.** Default, pressed, selected (gamepad), locked or disabled, and result feedback on
  every control. Every press shows it landed: a visible pressed state (about 0.95 scale, see
  [animate.md](animate.md)) and, where the project has UI sounds, a sound. Motion coherent and
  quick, never added only to make polish visible.
- **Conventions.** Run the convention check from [critique.md](critique.md#roblox-specifics)
  against [the baseline](roblox-conventions.md#the-baseline): close is the red X top right in the
  same place on every panel, disabled is gray, locked is a lock icon plus a word, an unaffordable
  price is red, Robux prices carry the Robux icon. Restore any the surface drifted from.
- **Purchase honesty**, wherever anything is sold
  ([roblox-conventions.md](roblox-conventions.md#purchase-honesty)): the price is on the Buy
  button; time left comes from the server and is worded neutrally; no pressure copy; Buy is apart
  from, and looks unlike, Close, Claim and Play; paid random items go through `PolicyService` and
  show their odds. A failure here is fixed before anything else on the surface.
- **Copy and code.** The game's terms, consistent capitalisation; remove debug prints, dead code
  and duplicated values; promote a value to a token only when it is reused.

### 5. Harden the states

Designs that work only with perfect data are not finished. Walk each:

- **Empty.** A kill feed with no kills, a leaderboard with one player, a shop with nothing owned, an
  inventory with no items. Say what happens next instead of showing nothing, when the player would
  wonder.
- **Loading.** An attribute reads `nil` until the server sets it; templates and remotes can arrive
  after the UI mounts; the character spawns late. Show a deliberate waiting state or render nothing
  on purpose, never a half-built frame or a flash of wrong values.
- **Error.** A remote answer says no (purchase refused, rate limit). Say what happened and what to
  do, near where the player acted, in plain words. Never show success before the server confirms.
- **Locked and disabled.** An ability on cooldown, an action the server blocks for now, an item not
  yet unlocked. Show it with more than colour: a fill or ring draining, a label, an icon, reduced
  contrast. Disabled is gray; locked is a lock icon plus a word, not only gray. Say why when it is
  not obvious.
- **Dead and respawning.** UI survives respawn (`ResetOnSpawn = false`); state tied to the old
  character resets; animations restart cleanly.
- **Extremes.** Display names at 20 characters, eight kills in a second, the server full, the
  largest text size, Roblox's automatic translation making strings longer.
- **Rapid and interrupted input.** Key spam, double taps, a finger that slides off a button
  mid-press, the window losing focus while a key is held. The next press always works; nothing
  sticks.
- **Context changes.** Rotating the phone, resizing the window, switching from gamepad to keyboard
  mid-round.

### 6. Verify and finish

Walk the path again with mouse, keyboard, touch and gamepad where they apply. Finish with a clean
diff: no stray churn, no orphaned code, no temporary sketches.

## Roblox specifics

Text that varies in length grows with it instead of clipping:

```lua
e("TextLabel", {
	AutomaticSize = Enum.AutomaticSize.Y, -- height follows wrapped lines
	Size = UDim2.new(1, 0, 0, 0),
	TextWrapped = true,
	FontFace = Font.fromEnum(Enum.Font.BuilderSansBold),
	TextSize = 18, -- a step from the type scale, never TextScaled on ScreenGui text
	Text = `{attackerName} defeated {victimName}`,
})
```

- For one line that must not wrap, use `TextTruncate = Enum.TextTruncate.AtEnd` and make sure the
  truncated part is not the information (the second name in a kill line usually is).
- `ScrollingFrame` content uses `AutomaticCanvasSize` instead of a hand-computed `CanvasSize`.
- Fast-changing values (cooldowns, timers) should not re-render the whole component every frame:
  in React-Lua, use bindings rather than state; in other libraries, their equivalent. Per-frame
  loops follow the project's performance guidance.
- `GuiService.PreferredTransparency`: multiply panel background transparency by it so players who
  asked for solid backgrounds get them.

## Check

Run `bash "${CLAUDE_SKILL_DIR}/scripts/ui-check.sh" <changed files>` until it prints nothing (or
only reasoned allow comments), then the project's formatter, linter and type checker if it uses
them, then the capture set from [adapt.md](adapt.md#the-capture-set) with the surface shown in its
hardest states. Report which critique findings were closed and which stay open, and the result of
the convention check and, where anything is sold, the purchase honesty check.
