# quieter

Turn down UI where too many things compete for the eye, without losing its color, its depth or its character.

## When to use

- The UI fights the world for attention, or tires the eyes over a long session.
- Several things are loud at once, so nothing stands out.
- Motion, flashes, badges or effects keep pulling the eye away from the game or from text.

Quieter removes competition. It does not turn a game screen into a calm web page. Saturated color
on what matters, Roblox's conventions (the red X, the premium stripe, rarity colors) and depth
(strokes, highlights, shadows that make a button look pressable) all stay. Quieter never trades
legibility for calm: a stroke or backing that keeps text readable stays.

On **Operate** (the in-round HUD), quieter means less noise: fewer accents, less motion, so the HUD
gets out of the way of play. On **Persuade** and **Experience**, quieter means one loud thing per
screen instead of five; the screen stays bright and the point of view stays. Quiet without intent
turns generic: grey text, one weight, identical boxes.

## Steps

1. Find what competes. Check each:
   - **Loud things at once:** more than one element at full saturation and full size on a screen.
   - **Saturation on minor things:** full-strength color on labels, secondary buttons or panels that
     only support the main action.
   - **Weight:** many heavy or ExtraBold elements competing.
   - **Badges:** stacked or permanent badges, red dots on things with nothing to act on, "NEW" tags
     the player has already seen.
   - **Effects behind text:** a glow, gradient sweep, particles or busy art behind words the player
     must read.
   - **Idle motion:** pulses, shines, bounces, things that never stop moving.
   - **Scale:** everything large, so nothing is.
2. Decide what stays loud. Very few things. On a round HUD, the one or two values the player acts
   on (often health and ammo) are the anchors and stay strong. On a shop or reward screen, the
   primary action or the reward. Everything else recedes behind it.
3. Plan per axis: which colors mute, which weights drop, which badges and loops go, where space
   grows.
4. Read [craft-floor.md](craft-floor.md), then edit.
5. Compare before and after over the same part of the map.

## Roblox specifics

**Color.**
- Mute the minor elements; leave the primary action, rewards, rarity and currency saturated (see
  [colorize.md](colorize.md)). Muted means a softer tone of the palette, not grey.
- Soften by changing the tokens, not by raising `BackgroundTransparency`. Transparency ties the
  result to whatever the world shows behind it, which changes every frame.
- Keep each meaning the game gives a hue, and Roblox's color conventions. Quieter lowers how many
  things are loud, not what a color means.
- Never grey text on a colored surface. Use a darker or lighter shade of that surface's hue.
- Change values in the token table in `DESIGN.md` (or the project's theme module), so every
  component quiets together.

**Weight and strokes.**
- Drop a step for everything that is not an anchor: ExtraBold to Bold, Bold to Medium. Never below
  Medium for text a player must read.
- Keep strokes that separate a panel from the world, keep a button looking pressable, or keep text
  readable. Remove strokes that separate nothing.
- Replace leftover `TextStroke*` and `BorderSizePixel` borders with `UIStroke` as you go; the
  checker flags them.

**Effects.** Depth stays: highlights, shadows and gradients that make a button or container read as
a solid object. Remove what competes: effects behind text, glows on things that do not matter
right now, several effects stacked on one element. Keep a scrim or stroke that keeps text readable
over the world; that is function, not decoration.

**Badges.** A red dot or count marks something the player can act on, and clears once seen. One
badge per entry button. Remove badges that never clear or mark nothing.

**Motion.** See [animate.md](animate.md).
- Stop idle loops: a pulse on a button that is simply ready, a shine that runs forever, anything
  moving behind text. Idle motion is for one thing that waits on the player, and it stops once
  acted on.
- Shorter distances and shorter times. Feedback on the HUD should finish in about 0.15 to 0.25 s.
- Ease out (`Enum.EasingStyle.Quart` or `Quint`, `Enum.EasingDirection.Out`). Never `Bounce`,
  `Elastic` or `Back` on the HUD.
- Keep press feedback and staged reward moments; quieter shortens them, it does not remove them.
- With `GuiService.ReducedMotionEnabled`, replace movement with a color or opacity change.

**Composition.** Smaller jumps between sizes for minor elements; the primary one stays clearly
bigger. Bring stray elements back onto the spacing scale. More space between groups, not more
panels.

**Keep:**
- hierarchy: one element still leads;
- saturated color on what matters: quiet is not greyscale;
- Roblox's conventions and the depth that makes controls look pressable;
- press feedback on every control;
- every non-color state cue;
- legibility over the brightest and darkest parts of the map.

## Check

- Run `bash "${CLAUDE_SKILL_DIR}/scripts/ui-check.sh"`. Then run the project's formatter, linter
  and type checker if it uses them (StyLua, selene, luau-lsp).
- Take the capture set from [adapt.md](adapt.md#the-capture-set): phone, PC, console, and the largest text size.
- Every task still works at a glance. One thing per screen is loudest, and it is the right one. Text
  still passes contrast over the brightest and darkest parts of the map. The screen still looks
  like a Roblox game, and like this game, not a template.
- Then run [polish.md](polish.md).
