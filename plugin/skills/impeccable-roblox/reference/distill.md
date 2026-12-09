# distill

Strip a screen to what the player needs. Remove what does not earn its place.

## When to use

- A screen feels cluttered, busy, or slow to read.
- Several elements say the same thing, or compete for the same spot.
- The surface has grown one feature at a time and nobody has cut anything since.

On **Operate** (the in-round HUD) every element costs a glance the player does not have mid-round.
On **Persuade** (shop, menus) too many choices stall the decision. On **Read** (help) extra words
hide the one rule the player came for. Distilling removes obstacles, not features.

## Steps

1. Name the one goal of the screen. For a round HUD: know your health and ammo, find the enemy, act.
2. List every element and ask of each: does the player need it right now to reach that goal?
   Sort into: essential, needed later (show it then), duplicate, decoration.
3. Look for the usual sources of clutter:
   - **Duplicates:** the same fact shown twice, such as a state given by color, an icon and a
     label all at once, where two would do.
   - **Too much variety:** more than one font family, more than four text sizes, more than three
     weights, colors with no job.
   - **Noise:** strokes, panels, gradients and glows that do not separate or signal anything.
   - **Choice overload:** several equal buttons with no clear first action.
4. Plan the cut before editing: what goes, what merges, what shows only when needed.
   If the goal or what is essential is unclear, ask the user before cutting.
5. Read [craft-floor.md](craft-floor.md), then edit. Remove first, then fix what the removal exposed.
6. Record what was removed and why in the surface's section of `DESIGN.md`, if the project has one.

## Roblox specifics

**Keep what only one element can tell.** Something that looks repeated may not be. An overhead
health bar sits above the player's own head, often out of their view, so a HUD health bar is not its
duplicate. A health bar for a glance and a number for exact decisions may both earn their place.
Check the reason before cutting.

**Show it when it applies.** Touch ability buttons exist only for touch input, a reload prompt only
when ammo is low, a cooldown sweep only during the cooldown. An element that matters for a few
seconds is `Visible` for those seconds.

**Visual budget for a surface.**
- One family (Builder Sans unless `DESIGN.md` commits to another). Three or four sizes, two or
  three weights. See [typeset.md](typeset.md).
- The game's meaning colors plus neutrals. Keep each meaning color paired with a non-color cue;
  that cue is not a duplicate. See [colorize.md](colorize.md).
- One spacing scale. See [layout.md](layout.md).

**Flatten the tree.** A `Frame` that only holds one child and has no layout, padding or
background is noise; give its job to the child. Never nest a panel inside a panel. An oversized
panel around one small control is a shell; shrink it to its content or remove it.

**Fewer layers on screen.** Each ScreenGui, panel and stroke is one more thing over the world the
player is trying to see. On the HUD, prefer text with a `UIStroke` to text on a panel when the
stroke alone keeps it readable.

**Copy.** Cut filler, not meaning. "Reloading" beats "Your weapon is currently reloading". See
[clarify.md](clarify.md).

**Code.** Remove components nothing mounts and constants nothing reads. Merge near-identical
variants into one component with a prop. Several components each running their own per-frame
loop to poll state is a code smell worth raising; the fix belongs to a performance pass (the
project's own performance guidance if it has any), not to a design pass.

**Do not cut:**
- non-color cues for states;
- the touch controls because a PC screenshot looked cleaner;
- gamepad selection or a visible Close button on a panel;
- anything server state needs the player to see (respawn time, a cooldown, a round timer);
- all hierarchy: one thing must still lead.

## Check

- Run `bash "${CLAUDE_SKILL_DIR}/scripts/ui-check.sh"`. Then run the project's formatter, linter
  and type checker if it uses them (StyLua, selene, luau-lsp).
- Take the capture set from [adapt.md](adapt.md#the-capture-set): phone, PC, console, and the largest text size.
- Compare before and after side by side. The primary element is found faster. Every task the
  screen supported still works on every input. Nothing the player needs disappeared.
- `DESIGN.md` (if the project has one) names what was removed. Then run [polish.md](polish.md).
