# colorize

Use color for meaning, hierarchy and mood, inside the game's existing color language.

## When to use

- A screen is grey and nothing tells the player where to look or what state they are in.
- Everything is equally bright, so the action, the reward or the price does not stand out.
- You add a state (ready, locked, on, selected, error) and need its color.
- Text is hard to read against the world, or a state is shown by color alone.

By surface mode: on **Operate** (the in-round HUD) color encodes action and state, and it has force
because it is rare. On **Persuade** (shop, menus) and **Experience** (death screen, round end, level
up, rare drop reveal), color may own large areas and carry the mood. **Read** surfaces use color for
wayfinding only. Colorize works inside the current look. A new palette is a new look: go through
[shape.md](shape.md).

## Steps

1. Read `DESIGN.md` first if the project has one. Note which colors are committed and which carry
   game meaning. Without it, read the colors the UI code already uses and say that you did.
2. Audit the target. Find: the surface, text and accent roles in use; places where grey hides
   state; contrast failures; states shown by color only.
3. Name the strategy before editing: the mood, the one color that leads, the contrast range, and
   how much of the screen gets color.
4. Build roles, not a bag of swatches: background, surface, raised surface, text, muted text,
   accent, danger, border, and the game meanings below (currency, rarity, premium and unaffordable
   among them where the game has them). A new role goes in the theme with a name that says its job.
5. Read [craft-floor.md](craft-floor.md), then edit. Change tokens in one place; components read them.
6. Check contrast and colorblind cues in screenshots, not by eye on a swatch.

## Roblox specifics

**Game meaning already taken.** Before picking a color, list the hues the game already uses for
meaning and record them in `DESIGN.md`. A typical list:

| Hue | Often means |
|---|---|
| green | health, success, ally |
| red | damage, danger, enemy |
| gold or yellow | currency, rare items |
| blue | an ability that is ready |
| team colors | which side a player is on |

Do not reuse a taken hue for anything else. If green is health, a green purchase button reads as
healing. Pick the accent for a new surface from what is left.

Roblox's own color conventions count as taken meanings, and players carry them between games
(see [roblox-conventions.md](roblox-conventions.md#the-baseline)). Keep them even where they overlap
the game's list:
- Close is a red square button with a white X.
- Disabled is gray. Locked is a lock icon plus a word, not gray alone.
- A price the player cannot afford shows in red.
- Premium or paid rewards carry a colored stripe or frame.
- Rarity follows the ladder players know: Common gray, Uncommon green, Rare blue, Epic purple,
  Legendary gold or orange. This is genre practice, not a Roblox doc. Always print the rarity word
  too; the color alone fails color-blind players.

**Tokens only.** Take every `Color3` from the token table in `DESIGN.md`, or from the project's
theme module (for example `Theme.luau`, named as `theme` in `.ui-check`); the `raw-color` rule
flags a `Color3` anywhere else. A color the table lacks goes into the table first, named for its
job. For rich text, build the hex from the token (`Theme.signal.danger:ToHex()`); never type a hex
string inline. Snippet names are illustrative; use the names the project gives.

**Never color alone.** Red and green are the hardest pair for the most common color blindness, and
games often use exactly that pair for enemy and ally, or damage and healing. Pair each state with a
second cue: a word, an icon, a shape, a size or fill change, or motion. Common cases:
- An ability button that pairs its ready color with a cooldown sweep and a seconds count. Good.
- A toggle (Sprint, auto-fire, a setting) whose on and off states differ only by fill color. It
  needs a second cue: a label change ("Sprint" / "Sprinting"), an icon, or a stroke.
- A hit or miss flash, a team, or an item rarity shown by color only.

**Contrast against a moving world.** Text needs at least 4.5:1 against what is behind it, large
text and icons 3:1. Behind HUD text is the 3D world, which changes every frame: sky, snow, neon,
shadow. Do not trust the average. Give text a backing:
- a panel from the surface token with partial transparency;
- a `UIStroke` child on the text (`ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual`);
- a `UIGradient` scrim behind a group.

Test over the brightest and darkest parts of the map. To compute a ratio:

```lua
local function luminance(c: Color3): number
	local function ch(v: number): number
		return if v <= 0.03928 then v / 12.92 else ((v + 0.055) / 1.055) ^ 2.4
	end
	return 0.2126 * ch(c.R) + 0.7152 * ch(c.G) + 0.0722 * ch(c.B)
end
local function contrast(a: Color3, b: Color3): number
	local la, lb = luminance(a), luminance(b)
	return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05)
end
```

**Player transparency setting.** Multiply each background's transparency by
`GuiService.PreferredTransparency` (1 by default, lower when a player wants solid backgrounds) and
listen for its change signal. Text and strokes keep their own values.

**Locked and disabled.** Controls often grey out during a cooldown, while the player is dead, or
before a round starts. Grey must still read as "unavailable", not as "broken": keep labels legible
and pair the grey with the cooldown sweep, a countdown or a short message. Something the player has
not unlocked yet gets a lock icon and a word ("Level 10"), not grey alone.

**Bright where it matters.** Roblox's guidance: bright, saturated colors for critical elements and
muted shades for minor ones, and moderation is key
([ui-ux-design](https://create.roblox.com/docs/production/game-design/ui-ux-design)).
- Saturated color goes on the primary action, rewards, rarity and currency. Secondary buttons,
  panels and labels take muted tones of the palette, not grey.
- One thing per screen is the loudest. If the Buy button, the reward and three badges are all at
  full strength, none of them leads.
- Depth is allowed and expected: a contrasting container behind buttons, highlights or shadows, a
  stroke around a panel, a `UIGradient` on a surface or button (for example lighter at the top,
  darker at the bottom). Build each stop from theme tokens.
- Gradient text only where [craft-floor.md](craft-floor.md) allows it: a large title, with a
  `UIStroke`, and contrast checked against the gradient's worst stop.
- Never put grey text on a colored surface; use a darker or lighter shade of that surface's hue
  instead.

**Lighting.** Roblox has no light and dark UI modes, but the world's lighting changes by map and
time of day. Check the palette under each.

## Check

- Run `bash "${CLAUDE_SKILL_DIR}/scripts/ui-check.sh"`; `raw-color` should be clean outside the
  theme module. Then run the project's formatter, linter and type checker if it uses them (StyLua,
  selene, luau-lsp).
- Take the capture set from [adapt.md](adapt.md#the-capture-set): phone, PC, console, and the largest text size,
  over a bright and a dark part of the map.
- Every color has a job. The eye lands on the intended action or state, and the loudest thing on
  screen is the one that matters. Roblox's color conventions are kept. Text passes contrast in
  every state. Each state still reads in a greyscale screenshot.
- Then run [polish.md](polish.md).
