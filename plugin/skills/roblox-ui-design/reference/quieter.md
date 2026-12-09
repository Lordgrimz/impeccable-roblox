# quieter

Turn down UI that is too loud, too bright or too busy, without losing its character.

## When to use

- The UI fights the world for attention, or tires the eyes over a long session.
- Everything is bold, saturated and outlined, so nothing stands out.
- Motion, flashes or glows keep pulling the eye away from the game.

On **Operate** (the in-round HUD), quieter means less noise: fewer accents, flatter shapes, less
motion, so the HUD disappears into play. On **Persuade** and **Experience**, quieter means a calmer
palette and more room; the drama drops but the point of view stays. Quiet without intent turns
generic: grey text, one weight, identical boxes. Restraint still needs a point of view.

## Steps

1. Find the sources of intensity. Check each:
   - **Saturation:** full-strength colors where a softer tone would do.
   - **Contrast extremes:** hard light-dark jumps everywhere, not only where it matters.
   - **Weight:** many heavy or ExtraBold elements competing.
   - **Effects:** thick strokes, glows, gradients, stacked outlines.
   - **Motion:** pulses, shakes, bounces, things that never stop moving.
   - **Scale:** everything large, so nothing is.
2. Decide what stays loud. Very few things. On a round HUD, the one or two values the player acts
   on (often health and ammo) are the anchors and stay strong. Everything else recedes behind them.
3. Plan per axis: which colors soften, which weights drop, what gets removed, where space grows.
4. Read [craft-floor.md](craft-floor.md), then edit.
5. Compare before and after over the same part of the map.

## Roblox specifics

**Color.**
- Soften by lowering saturation in the tokens, not by raising `BackgroundTransparency`.
  Transparency ties the result to whatever the world shows behind it, which changes every frame.
- Keep each meaning the game gives a hue (see [colorize.md](colorize.md)). Quieter lowers how much
  of it there is, not what it means.
- Let neutrals do most of the work. Color goes on state and the one action that matters.
- Never grey text on a colored surface. Use a darker or lighter shade of that surface's hue.
- Change values in the token table in `DESIGN.md` (or the project's theme module), so every
  component quiets together.

**Weight and strokes.**
- Drop a step: ExtraBold to Bold, Bold to Medium, for everything that is not an anchor.
- Thin `UIStroke`s (2 to 1) or raise their `Transparency`. Remove strokes that separate nothing.
- Replace leftover `TextStroke*` and `BorderSizePixel` borders with `UIStroke` as you go; the
  checker flags them.

**Effects.** Remove decorative `UIGradient`s, glow images, and layered shadows. Keep a scrim or
stroke that keeps text readable over the world; that is function, not decoration.

**Motion.** See [animate.md](animate.md).
- Shorter distances and shorter times. Feedback on the HUD should finish in about 0.15 to 0.25 s.
- Ease out (`Enum.EasingStyle.Quart` or `Quint`, `Enum.EasingDirection.Out`). Never `Bounce`,
  `Elastic` or `Back` on the HUD.
- Stop loops that run while nothing changes, such as a pulse on a button that is simply ready.
- With `GuiService.ReducedMotionEnabled`, replace movement with a color or opacity change.

**Composition.** Smaller jumps between sizes. Bring stray elements back onto the spacing scale.
More space between groups, not more panels.

**Keep:**
- hierarchy: one element still leads;
- some color: quiet is not greyscale;
- clear affordances: a button still looks pressable;
- every non-color state cue.

## Check

- Run `bash "${CLAUDE_SKILL_DIR}/scripts/ui-check.sh"`. Then run the project's formatter, linter
  and type checker if it uses them (StyLua, selene, luau-lsp).
- Take the capture set from [adapt.md](adapt.md#the-capture-set): phone, PC, console, and the largest text size.
- Every task still works at a glance. The anchors still lead. Text still passes contrast over the
  brightest and darkest parts of the map. The screen still looks like this game, not a template.
- Then run [polish.md](polish.md).
