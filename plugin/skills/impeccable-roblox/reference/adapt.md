# adapt

Make a surface work on phone, tablet, PC and console, with touch, gamepad and keyboard. Adapting
is rethinking the surface for each context, not scaling it.

## When to use

- A surface was built on one device and looks wrong, clipped, tiny or huge on another.
- A new surface needs its phone, PC and console layouts.
- Touch, gamepad or keyboard players are missing a control, a cue or focus.
- Any UI change, for [the capture set](#the-capture-set) below: it is the proof every command uses.

## Steps

1. **Name the source context.** Which device and input was this built on? What did it assume (a
   mouse, a wide screen, a keyboard key shown as text)? What already works?
2. **List the targets.** Two axes, read from the engine, never from a device model:
   - `GuiService.ViewportDisplaySize`: `Small` (phones, small tablets), `Medium` (laptops,
     desktops), `Large` (TVs).
   - `UserInputService.PreferredInput`: `Touch`, `Gamepad`, `KeyboardAndMouse`.
   Write down, per target, what must change: what no longer fits, what no longer works (hover on
   touch, tap targets on a TV), what is wrong for the platform.
3. **Restructure per display size.** Switch layouts, do not only scale. 75% of the width is a thumb
   bar on a phone and a billboard on a 4K TV. Small: fewer, larger things, nearer the thumbs; about
   five or six controls visible at once, menus one or two levels deep. Medium: the reference layout.
   Large: the same content at couch distance (8 to 10 feet), with phone-like density rather than
   desktop density, larger type, any control reachable in six presses or fewer from edge to edge,
   and nothing in the outer 5% where TVs crop (overscan). Numbers and sources:
   [roblox-conventions.md](roblox-conventions.md#numbers).
4. **Place around Roblox's own UI.** Read-or-tap UI uses `ScreenInsets = CoreUISafeInsets` (the
   default). `None` is only for full-bleed backgrounds. `DeviceSafeInsets` ignores Roblox's core UI.
   `SafeAreaCompatibility` is legacy. The topbar reserves 58 px since 2024 (it was 36; the number
   comes from Roblox's client code and is unverified in Creator Docs), so never hard-code it: read
   `GuiService.TopbarInset` (a `Rect`) and follow its changed signal, because it can read zero for
   the first frames and its height is 0 on Xbox.
5. **Touch.** Keep bottom left (thumbstick) and bottom right (jump button) clear. Give touch-control
   placement one owner: if the project has a touch-layout module that places its buttons around the
   jump button, add new touch controls there, never with offsets in a component; if it has none,
   keep every touch control's placement in one place rather than scattering offsets. Roblox's
   art-style tutorial asks for touch targets of at least 9 by 9 mm; in UI units, 44 px is the floor.
   Primary actions get more, as do young players (about 2 by 2 cm for young children, NN/g) and
   fast, repeated controls. Put primary touch actions near the thumbs, clear of the thumbstick and
   jump zones. Act on touch-down when speed matters, and never rely on hover.
6. **Gamepad.** When a menu opens, set `GuiService.SelectedObject` to its first control, and clear it
   on close. Mark the menu `SelectionGroup = true` and set `SelectionBehaviorUp/Down/Left/Right =
   Enum.SelectionBehavior.Stop` on its edges so focus cannot leave. Use `NextSelectionUp/Down/Left/
   Right` only where the automatic order is wrong. Theme the selection look with
   `SelectionImageObject`. How a gamepad player does something the design assumed a touch or mouse
   for (aiming a drag, typing into a custom keypad) is an open design question: take it to `shape`,
   do not invent it here.
7. **Keyboard and mouse.** Show the real key: `UserInputService:GetStringForKeyCode(Enum.KeyCode.Q)`
   follows the player's keyboard layout, and `GetImageForKeyCode` gives the gamepad button glyph.
   Hard-coded key letters (a badge that says "Q") are wrong on AZERTY and on gamepad.
8. **Text and keyboards.** If a surface needs a `TextBox`: while it has focus,
   `ContextActionService` holds keys back; calling `CaptureFocus` from a key binding can type that
   key into the box; on mobile the on-screen keyboard (`OnScreenKeyboardVisible`, `Size`,
   `Position`) covers the bottom of the screen and Roblox shifts UI to centre the focused box. iOS
   reports it late, Android can miss a row, and Studio reads about 28 px off.
9. Hand off to `polish` when each context feels native.

## Numbers

The floors to design and check against. Sources and the reasoning behind each are in
[roblox-conventions.md](roblox-conventions.md#numbers).

| What | Floor |
|---|---|
| Text a player must read | 18 px or more on phone and PC; 26 px or more at 1080p on console (Large); nothing below 14 |
| Contrast | 4.5:1 body text, 3:1 large text and icons, measured on the worst spot behind it |
| Touch target | 44 px or more; at least 9 by 9 mm; larger for primary actions and young players |
| Phone (Small) | about 5 to 6 controls visible at once; menus 1 to 2 levels deep |
| TV (Large) | essentials out of the outer 5%; phone-like density; 6 presses or fewer edge to edge |
| Topbar | read `GuiService.TopbarInset` or use `CoreUISafeInsets`; never a fixed number |
| Jump button | 70 px when the viewport's short side is 500 px or less, else 120 px (Roblox's PlayerModule code; unverified in Creator Docs) |

## Roblox specifics

One hook for both axes, so components switch layout instead of checking devices:

```lua
--!strict
local GuiService = game:GetService("GuiService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local React = require(ReplicatedStorage.Packages.React)

local function useDevice(): (Enum.PreferredInput, Enum.DisplaySize)
	local input, setInput = React.useState(UserInputService.PreferredInput)
	local size, setSize = React.useState(GuiService.ViewportDisplaySize)
	React.useEffect(function()
		local inputChanged = UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function()
			setInput(UserInputService.PreferredInput)
		end)
		local sizeChanged = GuiService:GetPropertyChangedSignal("ViewportDisplaySize"):Connect(function()
			setSize(GuiService.ViewportDisplaySize)
		end)
		return function()
			inputChanged:Disconnect()
			sizeChanged:Disconnect()
		end
	end, {})
	return input, size
end
```

Outside React-Lua, the same rule holds: read both properties once, follow their changed signals,
and disconnect when the UI goes away.

- `PreferredInput` replaces `TouchEnabled` and `LastInputType` checks: touch Windows laptops report
  `TouchEnabled`, and `LastInputType` flickers. `ui-check` flags `TouchEnabled` as `touch-enabled`.
- Size touch controls from the viewport's short side, as Roblox sizes its jump button (see
  [Numbers](#numbers)). Use `ViewportDisplaySize` for which layout, and the short side for touch
  control geometry.
- `UISizeConstraint` caps a panel's size; `UIAspectRatioConstraint` keeps a shape; `UIScale` scales
  a whole group but also scales strokes, and `UIStroke.BorderOffset` ignores `UIScale` (known bug).
- A gamepad player sees no hover. Every hover cue needs a selected-state twin.

## Check

Run `bash "${CLAUDE_SKILL_DIR}/scripts/ui-check.sh" <changed files>`, then take the capture set
below. For gamepad focus, also play with a real controller by hand (or a controller emulator, if
your Studio build has one) and walk every control: focus starts on the right control, stays inside
the menu and is always visible. The MCP server cannot press gamepad buttons; say so in the report.

## The capture set

The proof for any UI change. Studio connected through the Roblox Studio MCP server; Roblox's
`rbx-device-simulator-lua` skill documents the device calls (load it with `get_roblox_skill` if a
call fails). Follow the project's testing guidance, if it has any, for connecting, checking that
your code synced into Studio, and polling. Without the MCP server, the capture set cannot be taken:
say so and name what stays unproven.

1. **In Edit, list devices once** (`execute_luau`, `datamodel_type: "Edit"`):

   ```lua
   local svc = game:GetService("StudioDeviceSimulatorService")
   local rows = { `orientation={game:GetService("StarterGui").ScreenOrientation}` }
   for _, id in svc:GetDeviceListAsync() do
   	local info = svc:GetDeviceInfoAsync(id)
   	table.insert(rows, `{info.Name}|{info.DeviceForm.Name}|{info.Width}x{info.Height}`)
   end
   return table.concat(rows, "\n")
   ```

   Pick **phone** = the newest iPhone (`iPhone 17 Pro` in December 2026; do not compare numbers
   across brands, "Galaxy S25" is not newer), **PC** = `Average Windows`, **console** = `Xbox One`.
   Add the newest `Tablet` when the surface has a tablet layout, and portrait only when
   `ScreenOrientation` allows it.
2. **For each device**, in this order:
   - Edit: switch device. Device setters fail while a playtest server runs, so switch in Edit.

     ```lua
     local svc = game:GetService("StudioDeviceSimulatorService")
     local NAME = "<device name from step 1>"
     for _, id in svc:GetDeviceListAsync() do
     	if svc:GetDeviceInfoAsync(id).Name == NAME then
     		svc:SetDeviceAsync(id)
     		task.wait(0.2)
     		return `device={svc:GetDeviceAsync()} viewport={workspace.CurrentCamera.ViewportSize}`
     	end
     end
     return `NOT FOUND: {NAME}`
     ```

   - `start_stop_play` `{"is_start": true}`. Poll the `Client` until the game's ScreenGuis exist
     under `PlayerGui` and the character has spawned; put the surface in the state under review
     (press the ability, wait for the round to start, open the menu).
   - `execute_luau` `Client`: the layout probe below. Read every line.
   - `screen_capture` with a new `capture_id` per shot, and look at the image. It shows only the
     game's UI: Roblox's topbar, menu, player list and chat are missing, and the image is scaled to
     the Studio window (same aspect ratio as the device). Judge overlap with Roblox's UI from the
     probe's `topbar=` line, not from the image.
   - `get_console_output`: an error from the game's own scripts fails the proof.
   - `start_stop_play` `{"is_start": false}`.
3. **Largest text size.** On the PC device, during play, open the Roblox menu (Esc), find the text
   size setting and choose the largest. This step is by hand: `PreferredTextSize` and
   `ReducedMotionEnabled` are read-only to scripts, and although `user_keyboard_input` Escape opens
   the menu (`GuiService.MenuIsOpen` turns true), `screen_capture` does not show it, so the agent
   cannot find the setting. Ask the user to set it in the open playtest, then confirm with the probe
   (`textSize=Enum.PreferredTextSize.Largest`) and capture. Set reduced motion and background
   transparency the same way when the change touches motion or panels.
4. **Reset.** In Edit: `game:GetService("StudioDeviceSimulatorService"):StopSimulationAsync()`.

Layout probe (`Client`). It reports what the engine sees and what a screenshot hides, for every
enabled ScreenGui under `PlayerGui`, or only the one named in `ONLY`:

```lua
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local ONLY = "" -- a ScreenGui name to probe only that one; empty probes every enabled ScreenGui
-- Roblox's own ScreenGuis; probed only when named in ONLY
local ROBLOX_OWNED: { [string]: boolean } = { TouchGui = true, Chat = true, BubbleChat = true, Freecam = true }
local playerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
if playerGui == nil then
	return "NO PlayerGui"
end
local viewport = workspace.CurrentCamera.ViewportSize
-- TVs crop up to 5% at each edge. AbsolutePosition starts below the topbar inset; add it back.
local tv = GuiService.ViewportDisplaySize == Enum.DisplaySize.Large
local inset = GuiService:GetGuiInset()
local margin = viewport * 0.05
local lines = {
	`viewport={viewport} display={GuiService.ViewportDisplaySize} input={UserInputService.PreferredInput}`,
	`textSize={GuiService.PreferredTextSize} reducedMotion={GuiService.ReducedMotionEnabled} topbar={GuiService.TopbarInset}`,
}
local function shown(gui: Instance, root: Instance): boolean
	local node: Instance? = gui
	while node and node ~= root do
		if node:IsA("GuiObject") and not node.Visible then
			return false
		end
		node = node.Parent
	end
	return true
end
local probed = 0
for _, screen in playerGui:GetChildren() do
	local wanted = if ONLY == "" then not ROBLOX_OWNED[screen.Name] else screen.Name == ONLY
	if screen:IsA("ScreenGui") and screen.Enabled and wanted then
		probed += 1
		local origin, bounds = screen.AbsolutePosition, screen.AbsoluteSize
		table.insert(lines, `gui={screen.Name} screen={bounds} insets={screen.ScreenInsets}`)
		for _, gui in screen:GetDescendants() do
			if gui:IsA("GuiObject") and shown(gui, screen) then
				local p, s = gui.AbsolutePosition - origin, gui.AbsoluteSize
				if p.X < -1 or p.Y < -1 or p.X + s.X > bounds.X + 1 or p.Y + s.Y > bounds.Y + 1 then
					table.insert(lines, `OFFSCREEN {gui:GetFullName()} pos={p} size={s}`)
				end
				local readable = false
				if gui:IsA("TextLabel") or gui:IsA("TextButton") then
					readable = gui.Text ~= ""
					if readable and not gui.TextFits then
						table.insert(lines, `TEXT-CLIPPED {gui:GetFullName()}`)
					end
				end
				local q = gui.AbsolutePosition + inset -- position from the screen's top-left corner
				if tv and (readable or gui:IsA("GuiButton"))
					and (q.X < margin.X or q.Y < margin.Y or q.X + s.X > viewport.X - margin.X or q.Y + s.Y > viewport.Y - margin.Y) then
					table.insert(lines, `TV-EDGE {gui:GetFullName()} pos={q} size={s}`)
				end
				if gui:IsA("GuiButton") and (s.X < 44 or s.Y < 44) then
					table.insert(lines, `SMALL-TARGET {gui:GetFullName()} size={s}`)
				end
			end
		end
	end
end
if probed == 0 then
	return if ONLY == "" then "NO enabled ScreenGui under PlayerGui" else `NO enabled ScreenGui named {ONLY}`
end
return table.concat(lines, "\n")
```

- The probe checks ScreenGuis only. SurfaceGuis and BillboardGuis are world UI; judge them from
  captures (see [world-ui.md](world-ui.md)).
- `PlayerGui` also holds Roblox's own ScreenGuis: `TouchGui` (the touch controls, on touch
  devices), `Chat`, `BubbleChat`, and `Freecam` in Studio. The probe skips them, because their lines
  are not the game's findings (the touch thumbstick frame always reports `OFFSCREEN`). Lines under
  another ScreenGui you do not own, such as a third-party module's, are noise too; set `ONLY` to
  silence them.
- Phone presets report `input=Enum.PreferredInput.Touch`, so phone captures prove the touch
  controls. The Xbox preset reports `KeyboardAndMouse` (no controller is connected): a console
  capture proves size, `display=Large` and the taller topbar (87 px), not controller prompts or
  selection. Check those in code and say they are unproven rather than forcing gamepad input.
- `TV-EDGE` (console capture only, where the display size is `Large`): text or a button within 5%
  of a screen edge, where a TV can crop it. Move it inward on TVs. Icons and decoration are not
  checked; look at those on the capture yourself.
- `SMALL-TARGET` on a non-interactive frame that happens to be a button is noise; on a control the
  player taps, it is a finding.

Report one row per capture:

| Device | Display | Input | Text size | Issues |
|---|---|---|---|---|
| iPhone 17 Pro | Small | Touch | default | ... |
| Average Windows | Medium | KeyboardAndMouse | default | ... |
| Average Windows | Medium | KeyboardAndMouse | Largest | ... |
| Xbox One | Large | KeyboardAndMouse | default | ... |
