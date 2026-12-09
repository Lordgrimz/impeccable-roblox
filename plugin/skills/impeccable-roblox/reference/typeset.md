# typeset

Make text carry hierarchy and stay readable on every device, at every text size, over a moving 3D world.

## When to use

- Text roles blur together, sizes look arbitrary, or labels are hard to read mid-round.
- A component uses `Enum.Font.Gotham*`, `Arial`, `TextScaled` or `TextStroke*`.
- Numbers jitter as they change, or text overflows at a large text size or in another language.
- Text is thin, light or decorative, or smaller than the size floor on a phone or a TV.

By surface mode: **Operate** (the in-round HUD) wants Builder Sans, a fixed scale, and digits that
never move. **Read** (tutorial, help) wants comfortable line length and line height. **Persuade**
and **Experience** may let a heavy display face and a big size carry the voice in titles, alerts
and currency. Every mode: legible over pretty. Keep the current families unless the task is a new
look; a new look goes through [shape.md](shape.md) and `DESIGN.md`.

## Steps

1. List the text roles the screen needs. A round-based HUD might have: ammo count (48), round
   timer (36), a banner such as "Round over" (36), a status line (24), a kill feed line (18) and
   control labels (18). Six roles is already a lot for a HUD.
2. Assess with evidence (file and property): which faces and weights are in use and why; whether
   adjacent roles differ enough to read as different jobs; whether repeated roles match across
   components; what happens at the largest text size and with 30% longer translated text.
3. Set the system: the roles, the scale, the weights, and which values are authoritative. Use the
   fewest roles that make the hierarchy obvious. Combine size, weight and space; do not make size
   do all the work.
4. Read [craft-floor.md](craft-floor.md), then edit. Put the scale in the theme and read it from components.
5. Check every string at every size it ships at.

## Roblox specifics

**Builder Sans is the default family.** It is Roblox's own font. Gotham and Arial are deprecated,
and the `legacy-font` rule flags them. Set weight through `FontFace`:

```lua
e("TextLabel", {
	FontFace = Font.fromEnum(Enum.Font.BuilderSansBold),
	-- or: Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.ExtraBold)
	TextSize = Theme.type.display.size,
})
```

Enums: `BuilderSans`, `BuilderSansMedium`, `BuilderSansBold`, `BuilderSansExtraBold`. Roblox
cannot load web fonts. The choice is Roblox's font list. Uploading your own font asset may be
possible (unverified); do not plan a look around it. A game whose `DESIGN.md` commits to another
current Roblox family keeps it; the point is to leave the deprecated ones.

**A display face for titles.** A heavy display face from Roblox's font library for titles, alerts
and currency counters is a normal choice, not a special one; a rounded cartoon face is common in
the genre and fine. Builder Sans ExtraBold is the safe default. Record the face in `DESIGN.md` and
use it only for those roles; body text, labels and anything longer than a few words stay in Builder
Sans. Never a thin, light, script or decorative face: Roblox's own rule is that legible matters
more than pretty. No text a player must read below Medium weight.

**A small fixed scale.** Pick about five sizes, for example 14, 18, 24, 36, 72, each a clear step
from the next. Operate surfaces want a tighter ratio than Persuade. Replace one-off sizes with
the nearest role. Use two or three weights at most: Bold for labels, ExtraBold for display.

**A size floor per device.** Body text and labels at least 18 on phone and PC, and at least 26 at
1080p on console (`ViewportDisplaySize` Large). Nothing a player must read below 14; 14 is for
fine print such as a legal line. These come from the Xbox Accessibility Guidelines and outside game
guidance; the values and sources are in [roblox-conventions.md](roblox-conventions.md#numbers).
Check them at the default text size, then again at the largest.

**Case.** All caps is fine for a one- or two-word label or tag ("PLAY", "LIVE EVENT"). Anything
longer is sentence case (Xbox Accessibility Guideline 101).

**No `TextScaled` on ScreenGui text.** It ignores `GuiService.PreferredTextSize`, so a player who
raises text size gets nothing. Fixed `TextSize` respects it. If a label truly must shrink, add a
`UITextSizeConstraint` with `MinTextSize` of at least 9. In-world text on a BillboardGui or
SurfaceGui is a separate case covered in [world-ui.md](world-ui.md); mark a justified use with
`-- ui-check: allow text-scaled <reason>`.

**Room to grow.** Text that can lengthen (translations, display names, a larger text size) gets
`AutomaticSize` and `TextWrapped`, or `TextTruncate = Enum.TextTruncate.AtEnd` for single-line
names. `TextFits` and `TextBounds` tell you at runtime whether a string fits;
`TextService:GetTextBoundsAsync` measures before you place it.

**Stable numbers.** Digits that change (ammo, cooldown seconds, a round timer, a currency counter)
must not shift the layout. Give each digit its own fixed-width slot, or use a monospace face such
as `Enum.Font.RobotoMono` for the number only, not as a "techy" costume. Whether Builder Sans has
tabular figures is unverified, so do not rely on it. Center or right-align a changing number inside
a fixed box, like a cooldown's `"%.1f"` inside an ability button.

**Legibility over a 3D world or art.** Text that sits over the world, a picture or a gradient gets
a `UIStroke` child (`ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual`) or a solid backing. The
common pattern is a white or light label with a dark stroke. A panel or a gradient scrim works for a
group. `TextStroke*` properties are the old way; the `text-stroke` rule flags them. Light text on
dark reads thinner, so go one weight up.

**Lines and measure.** Game screens avoid paragraphs: a label, a number with its icon, a short
title. Multi-line text belongs on **Read** surfaces. There, `LineHeight` (default 1) needs about 1.2
to 1.4, and prose stays at about 45 to 75 characters per line by capping width with
`UISizeConstraint`.

**Inline emphasis.** `RichText = true` with `<b>` or `<font>` tags, for example bold names in a
kill feed line. Escape `<`, `>` and `&` in anything a player wrote before putting it in rich text.

**Tokens.** Take every text size and font face from the token table in `DESIGN.md`, or from the
project's theme module (for example `Theme.luau`) if it has one. A value the table lacks goes into
the table first, named for its job; never invent one in a component. Snippet names such as
`Theme.type.display` are illustrative; use the names the project gives.

## Check

- Run `bash "${CLAUDE_SKILL_DIR}/scripts/ui-check.sh"`; `legacy-font`, `text-scaled` and
  `text-stroke` should be clean or carry an allow comment with a reason. Then run the project's
  formatter, linter and type checker if it uses them (StyLua, selene, luau-lsp).
- Take the capture set from [adapt.md](adapt.md#the-capture-set): phone, PC, console, and the largest text size.
- In every shot: each role is recognizable without reading it, no text clips or overlaps, changing
  numbers hold still, text meets the size floor for that device, and text reads over the brightest
  and darkest parts of the map.
- Answer each item with a screenshot or a value. Then run [polish.md](polish.md).
