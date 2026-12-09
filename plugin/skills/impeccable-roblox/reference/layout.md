# layout

Turn what matters most on a screen into where things sit, how they group, and how much room they get.

## When to use

- Spacing looks random, elements overlap, or the eye does not know where to land.
- A screen breaks on a phone, a console TV, or with the largest text size.
- You add an element to a screen that already has a layout.

Scale it by surface mode. **Operate** (the in-round HUD) wants a predictable structure that stays
out of the world's way: the center of the screen belongs to the crosshair, the target or whatever
the player is watching. **Read** (tutorial, help) wants a calm single column. **Persuade** and
**Experience** lead with size: the primary action, the best-value item or the reward is clearly
bigger, and they may break symmetry when the moment earns it. Layout changes structure inside the
current look. A new look belongs to [shape.md](shape.md) and `DESIGN.md`. In-world UI (nameplates,
SurfaceGui signs, kiosks) follows [world-ui.md](world-ui.md).

## Steps

1. Name the screen's job in one sentence before you move anything. A round HUD's job might be
   "see my health and ammo, find the enemy, act". Everything else supports that.
2. Assess what is there. Take screenshots (see [adapt.md](adapt.md)) and answer with evidence:
   - **Reading order.** Blur your eyes. Can you still find the primary element, then the secondary?
   - **Grouping.** Are related items close and unrelated items apart, or do frames and strokes
     make up for weak spacing?
   - **Rhythm.** Do tight and wide gaps alternate on purpose, or is one gap repeated everywhere?
   - **Density.** Does each corner hold only what a player needs mid-round? Count the controls
     visible at once on a phone.
   - **Extremes.** Long display names, a full kill feed, the largest text size, a small phone.
3. Write a spatial thesis: the primary path, what groups, what leads, the spacing rhythm, and how
   the structure changes between Small, Medium and Large viewports and between inputs.
4. Read [craft-floor.md](craft-floor.md), then edit.
5. Pick one layout owner per container (see below) and move every child under it.
6. Do the arithmetic. A row's width is its children plus gaps plus `UIPadding` plus stroke
   thickness. For a row of fixed slots (a hotbar, ammo pips):
   `WIDTH = SLOTS * SLOT_WIDTH + (SLOTS - 1) * SLOT_GAP`. A border `UIStroke` draws outside the
   box by default (`BorderStrokePosition = Outer`); count it, or set `Inner` so it stays inside.
7. Take the screenshots again and fix what one look shows before looking again.

## Roblox specifics

**Hierarchy by size.** The thing the screen exists for is the biggest thing on it. In a shop, the
best-value item is bigger, with more padding, than its neighbors (Roblox's
[ui-ux-design](https://create.roblox.com/docs/production/game-design/ui-ux-design) guidance). On a
panel, the primary action is the largest button, and a tertiary action (Close, Back, a filter) is
much smaller. Equal-sized cards with equal-sized buttons leave the player to guess.

**Known positions.** Players hop between games, so keep the places they look: Close top-right on the
panel, the price on the Buy button, a battle pass's final reward large at the track's end. See
[roblox-conventions.md](roblox-conventions.md#the-baseline).

**How much fits.** On a phone, about 5 to 6 controls visible at once, and menus at most 1 to 2
levels deep; fold the rest into a menu. On a TV, keep a phone's density, not a desktop's: fewer,
larger things for couch distance. A gamepad player should cross the screen edge to edge in at most
6 presses. Values and sources in [roblox-conventions.md](roblox-conventions.md#numbers).

**One owner per container.** A container is arranged by exactly one of: a `UIListLayout`, a
`UIGridLayout`, or shared math in one module. Touch buttons near Roblox's jump button are a common
case for shared math: one module computes every touch control's position (Sprint, Dash, Reload and
the jump button's space), so they cannot overlap. Inside a `UIListLayout` or `UIGridLayout` the
layout sets `Position`; never nudge a child with a guessed offset there. Change `Padding`,
`SortOrder`/`LayoutOrder` or the child's `Size` instead.

**Flex instead of hand math** when children vary in size:

```lua
e("Frame", { Size = UDim2.new(1, 0, 0, 48), BackgroundTransparency = 1 }, {
	Layout = e("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween,
		Padding = UDim.new(0, Theme.space.gap),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}),
	Label = e("TextLabel", { LayoutOrder = 1, AutomaticSize = Enum.AutomaticSize.X }, {
		Flex = e("UIFlexItem", { FlexMode = Enum.UIFlexMode.Shrink }),
	}),
})
```

`Wraps = true` on a `UIListLayout` lets a row of buttons wrap on a narrow screen.

**One sizing strategy per screen.** Either Scale sizes held by `UISizeConstraint` and
`UIAspectRatioConstraint`, or Offset sizes from the spacing scale with one `UIScale` at the root
of that screen. An Offset HUD can shrink on small phones through that root `UIScale`, which keeps
any slot math inside it intact. Do not mix both in one tree.

**Spacing scale.** Use a 4-based scale (4, 8, 12, 16, 24, 32, 48) from the theme. A value off the
scale needs a reason in a comment, such as matching Roblox's jump button.

**Tokens.** Take every spacing and radius value from the token table in `DESIGN.md`, or from the
project's theme module (for example `Theme.luau`) if it has one. A value the table lacks goes into
the table first, named for its job; never invent one in a component. Snippet names such as
`Theme.space.gap` are illustrative; use the names the project gives. With no `DESIGN.md` and no
theme module, say so; `document` writes `DESIGN.md` from what the code already uses.

**Screen size.** `GuiService.ViewportDisplaySize` (Small, Medium, Large) is the switch for a
different layout, not a scaled copy of the desktop one. Touch controls placed next to Roblox's
jump button keep the jump button's own sizing rule (70 px when the short axis is at most 500 px,
else 120 px; read from Roblox's PlayerModule code, unverified in the docs), so they stay in
proportion with it.

**Safe areas and reserved space.**
- Set `ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets` on any ScreenGui with things a player
  taps or reads. It keeps them clear of notches and Roblox's own buttons.
- The topbar takes the top 58 px in the current client (from client code, unverified in the
  docs). Read `GuiService.TopbarInset` instead of hard-coding it, and
  keep HUD elements out of that band, the top-left corner above all, where Roblox's menu button sits.
- On phones the thumbstick owns the bottom-left and the jump button the bottom-right. Primary touch
  actions go near the thumbs, along the lower edges, but clear of both zones. Only the one module
  that owns the touch controls places anything near them.
- Keep the screen center clear during play. Put HUD elements far enough from center that they never
  cover what the player is aiming at or reading.

**Order and depth.** Gamepad selection should follow visual order; set `NextSelection*` where
the automatic guess is wrong. Use `ZIndex` within a ScreenGui and `DisplayOrder` between
ScreenGuis, never both to fix one overlap.

**Content-sized boxes.** `AutomaticSize` for anything holding text that grows (localization, large
text), capped with `UISizeConstraint` so it cannot grow over the play area.

**Touch targets.** Roblox's art-style tutorial asks for at least 9×9 mm; use 44 as the floor in
Roblox UI units, and larger for primary actions, since young children need about 2×2 cm (see
[roblox-conventions.md](roblox-conventions.md#numbers) and [adapt.md](adapt.md)). A small visible
mark can sit inside a larger invisible `TextButton`.

**Anti-patterns.** A large panel around one small control. Offsets fighting a `UIListLayout`.
Widths that ignore padding and stroke and clip the last child.

## Check

- Run `bash "${CLAUDE_SKILL_DIR}/scripts/ui-check.sh"` and fix or justify each finding. Then run the
  project's formatter, linter and type checker if it uses them (StyLua, selene, luau-lsp).
- Take the capture set from [adapt.md](adapt.md#the-capture-set): phone, PC, console, and the largest text size.
- In every shot: the primary element reads first and is the biggest, nothing overlaps Roblox's
  buttons or the topbar, the screen center is clear during play, a phone shows no more than about 6
  controls, long display names and a full kill feed fit, and gamepad selection moves in visual order
  and crosses the screen in at most 6 presses.
- Answer each item with a screenshot or a value, not a bare "yes". Then run [polish.md](polish.md).
