# World UI

Rules for UI drawn in the 3D world: `SurfaceGui` on a part, `BillboardGui` over a head or object.
Typical pieces: overhead nameplates and health bars, SurfaceGui signs and leaderboards, shop
kiosks, quest markers, custom interaction prompts. World UI is not a mode; it serves whichever
surface it belongs to. A health bar over an enemy serves the round, so Operate rules apply: readable
fast, at range, mid-fight. A shop kiosk sign serves the shop, so Persuade rules apply.

## When it applies

- Adding or changing a nameplate, an overhead bar, a sign, or a marker over a player or object.
- A world label that is hard to read, too small far away, too big up close, dimmed by lighting, or
  visible through walls.

## Rules

1. **Show only what the server would let the player use.** World UI that carries game information
   follows the same rule the server judges by. If the server counts an interaction only from the
   front of a board, or only within a range, the label fades out before that limit, not after. If
   walls block it on the server, walls hide it (`AlwaysOnTop = false`). Never draw information
   through geometry the server treats as blocking.
2. **Readable at the full range.** Text in the world shrinks with distance. Decide the farthest
   distance the label must be read at and make sure the text is still legible there on a phone
   (Small) capture. A board that must stay readable far away can grow with camera distance past a
   set distance, so its text keeps a usable on-screen size instead of a fixed world size.
3. **Pick the sizing mode on purpose.**
   - `SurfaceGui.SizingMode = FixedSize` with a fixed `CanvasSize`: the canvas is a constant
     number of pixels stretched over the face, so content grows with the part. Use it for a board
     whose text must scale with the part: with `PixelsPerStud` the canvas grows instead, and
     `TextScaled` stops at its 100 px cap.
   - `PixelsPerStud`: the canvas grows with the part; good for signs with lots of text at a fixed
     size in the world.
   - `BillboardGui.Size` in scale is studs (shrinks with distance); in offset it is screen pixels
     (constant on screen). Mix them deliberately; set `MaxDistance` so labels do not clutter the
     horizon.
4. **Constant brightness.** `LightInfluence = 0` so map lighting, shadows and time of day never dim
   the text. Give text a backing (a panel or window behind it) so contrast does not depend on what
   is behind it in the world.
5. **`TextScaled` is allowed here, and only here.** On a fixed world canvas the whole board scales,
   so the text size follows the board and legibility comes from rule 2. (Whether the player's
   PreferredTextSize changes world text at all is unverified; the board's scale decides it here.)
   Mark it: `TextScaled = true, -- ui-check: allow text-scaled fixed SurfaceGui canvas`. ScreenGui
   text never gets this exception.
6. **States need more than hue.** A danger state that only turns a board red is colour-only. Add a
   non-colour cue (an outline on the body with a `Highlight`, an icon, a word, a changed shape),
   keep one in any new state, and check the capture in greyscale.
7. **One-sided boards stay one-sided.** A board meant to be read from one side draws on one face
   (`Face = Enum.NormalId.Front`) and leaves the back blank. A second face or a second SurfaceGui on
   the back breaks rule 1 when the server limits reading to the front.
8. **Decide what the owner sees.** Any over-head UI must answer: what does its owner see of it? A
   player's own nameplate or health bar is often hidden from them and shown on their HUD instead;
   decide it on purpose either way.

## Roblox specifics

A one-sided SurfaceGui board, a reference for new world UI:

```lua
e("SurfaceGui", {
	Adornee = window, -- the part the board draws on
	Face = Enum.NormalId.Front,
	SizingMode = Enum.SurfaceGuiSizingMode.FixedSize,
	CanvasSize = Vector2.new(320, 130), -- the face's aspect
	LightInfluence = 0,
	AlwaysOnTop = false, -- walls hide it
	ResetOnSpawn = false, -- lives in PlayerGui; the UI code owns its lifetime
})
```

- A `SurfaceGui` or `BillboardGui` that adorns a part lives in `PlayerGui` (React-Lua can portal it
  there with `ReactRoblox.createPortal`); it does not draw inside a ScreenGui.
- Place every world element from one per-frame loop (one `PreRender` loop for all boards, not one
  per board), and follow the project's performance guidance for its rules. `Model:ScaleTo` is
  costly: skip changes under a few percent.
- Unparent boards out of range instead of hiding them every frame; set fades through a binding (or
  your library's equivalent).
- `Highlight` instances are limited per client, and a disabled one still takes a slot: create it
  only while the state is on.
- Fade with `TextTransparency` and `BackgroundTransparency`; do not tween a `CanvasGroup` per board
  (memory cost per instance).

## Check

1. `bash "${CLAUDE_SKILL_DIR}/scripts/ui-check.sh" <changed files>`: world UI should report nothing
   but reasoned `text-scaled` allows.
2. A playtest with at least two players, captured on phone and PC from the capture set in
   [adapt.md](adapt.md#the-capture-set). By hand: in Studio's Test tab, set the testing mode to
   **Server & Clients**, pick the client count and press Play. Through the MCP server,
   `start_stop_play` starts a solo test only; `StudioTestService:ExecuteMultiplayerTestAsync(numPlayers)`
   needs plugin security, which `execute_luau` on `Edit` has. Capture the target:
   - in front at close range and at the farthest distance it must be read: readable in both;
   - for a one-sided board, at an angle inside the server's limit, near it, past it and from
     behind: readable, fading, blank;
   - behind a wall: hidden;
   - in a bright and a dark part of the map: same brightness;
   - in each state: readable as that state in greyscale.
3. Report which of these were captured and which were not.
