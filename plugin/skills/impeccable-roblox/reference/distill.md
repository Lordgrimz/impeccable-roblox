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
   - **Duplicates:** the same fact shown twice, such as a number in two places on one screen, or
     a heading that repeats what the button says. An icon with a short label is not a duplicate;
     it is how young players read a screen.
   - **Too much variety:** more than one body family plus one display face, more than four text
     sizes, more than three weights, colors with no job.
   - **Noise:** anything that does not separate, signal or celebrate. A stroke that lifts a panel
     off the world separates; a rarity frame signals; a burst on a reward celebrates. A fourth
     stroke, a glow on a label nobody needs, a panel around one control do none of these.
   - **Words:** count the words a player must read on the main path, and cut toward icons and one-
     to three-word labels. A sentence becomes a label, a paragraph becomes a picture of the item or
     reward ("500" with a coin icon, not "You will receive 500 coins"). Game screens hold no
     paragraphs; teaching uses arrows, outlines and dimming (see [onboard.md](onboard.md)).
   - **Choice overload:** several equal buttons with no clear first action.
4. Plan the cut before editing: what goes, what merges, what shows only when needed, and the word
   count before and after. If the goal or what is essential is unclear, ask the user before
   cutting.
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
- One body family (Builder Sans unless `DESIGN.md` commits to another), plus at most one heavy
  display face for titles, alerts and currency. Three or four sizes, two or three weights. See
  [typeset.md](typeset.md).
- The game's meaning colors, saturated on what matters and muted on the rest. Keep each meaning
  color paired with a non-color cue; that cue is not a duplicate. See [colorize.md](colorize.md).
- One spacing scale. See [layout.md](layout.md).

**Flatten the tree.** A `Frame` that only holds one child and has no layout, padding or
background is noise; give its job to the child. Never nest a panel inside a panel. An oversized
panel around one small control is a shell; shrink it to its content or remove it.

**Fewer layers on screen.** Each ScreenGui, panel and stroke is one more thing over the world the
player is trying to see. On the HUD, prefer text with a `UIStroke` to text on a panel when the
stroke alone keeps it readable.

**Copy.** Cut filler, not meaning. "Reloading" beats "Your weapon is currently reloading". Many
players are young and skip text, so a picture of the thing beats a word for it, and a word beats a
sentence. See [clarify.md](clarify.md).

**Code.** Remove components nothing mounts and constants nothing reads. Merge near-identical
variants into one component with a prop. Several components each running their own per-frame
loop to poll state is a code smell worth raising; the fix belongs to a performance pass (the
project's own performance guidance if it has any), not to a design pass.

**Do not cut:**
- non-color cues for states;
- the touch controls because a PC screenshot looked cleaner;
- gamepad selection or a visible Close button on a panel (the red X in its usual corner);
- Roblox's conventions players already know: the price on the Buy button, the premium stripe, a
  lock icon on locked items, the depth that makes a button look pressable (see
  [roblox-conventions.md](roblox-conventions.md#the-baseline));
- anything server state needs the player to see (respawn time, a cooldown, a round timer);
- all hierarchy: one thing must still lead.

## Check

- Run `bash "${CLAUDE_SKILL_DIR}/scripts/ui-check.sh"`. Then run the project's formatter, linter
  and type checker if it uses them (StyLua, selene, luau-lsp).
- Take the capture set from [adapt.md](adapt.md#the-capture-set): phone, PC, console, and the largest text size.
- Compare before and after side by side. The primary element is found faster. The words a player
  must read went down. Every task the screen supported still works on every input. Nothing the
  player needs disappeared.
- `DESIGN.md` (if the project has one) names what was removed. Then run [polish.md](polish.md).
