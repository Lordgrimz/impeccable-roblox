# animate

Use motion to explain state, cause and result, or to give one dramatic moment its weight.
Motion without a job is debt.

## When to use

- Feedback is missing or late: a press, a hit, a miss, a cooldown ending.
- A state change or a panel appearing is hard to follow.
- A dramatic moment (a death screen, round end, level up, a rare drop reveal) needs authorship.
- Existing motion feels slow, jittery or ignores reduced motion.

## Steps

1. **Read the mode.** Operate (the HUD): motion is feedback and state only, and never delays input.
   Experience (dramatic moments): motion may carry the voice, as one rehearsed sequence. Persuade
   and Read: one entrance at most, then quick transitions.
2. **Find the job.** Animate only where motion would acknowledge an action, make a state change
   legible, keep continuity when something moves or appears, or direct attention at a moment that
   matters. A static element is not a reason.
3. **Write the motion thesis** before code, in four lines:
   - **Focal moment:** the one sequence that deserves authorship, if any.
   - **Continuity:** state or layout changes that need explaining.
   - **Feedback:** controls and results that need acknowledging.
   - **Budget:** what runs every frame and on how many instances.
   The focal moment comes from this game: a generic fade-and-rise or bounce is not a thesis.
4. **Choose the material by meaning.** Position and size for movement and relationship;
   transparency for appearing and fading; colour for state; `UIScale` for a press or a pop;
   `UIStroke` thickness or transparency for focus and readiness; `UIGradient` offset or rotation for
   energy; `CanvasGroup.GroupTransparency` to fade a whole group as one. One strong idea per
   surface, not a stack of effects.
5. **Set timing and easing** (below). Exits faster than entrances. Natural deceleration
   (`Quint` or `Exponential`, `Out`). No `Bounce` or `Elastic` by reflex.
6. **Design reduced motion** for every movement (below).
7. **Review the motion** with evidence (below), then hand off to `polish`.

### Timing

| Duration | Use |
|---|---|
| 0 ms | a pressed key or typed character appearing; input feedback never waits on animation |
| 100 to 150 ms | press feedback, a pop on a result |
| 150 to 300 ms | routine state changes, a control lighting up when ready |
| 300 to 500 ms | a panel opening, a layout change |
| 500 to 800 ms | one authored moment (a death, a level up) |

A result colour that holds about 0.5 s and fades over 0.4 s is long enough to read and short
enough not to block the next action. Use it as the house rhythm for results unless `DESIGN.md`
sets another.

### Hover and press

Keep the hit area still. Animate a child (a fill, a scale on an inner frame), never the button's
own `Size` or `Position`, or it slides out from under the pointer and flickers. Every hover cue
needs a gamepad-selected twin and a touch-press twin.

### Reduced motion

`GuiService.ReducedMotionEnabled` is the player's setting. When it is on, remove or shorten spatial
movement (sliding, scaling, shaking, camera moves) and keep the meaning: swap movement for a fade
(`GroupTransparency`), or set the end state at once. Feedback that confirms an action stays
visible: a hit flash still flashes its colour, it just does not fly.

## Roblox specifics

Drive time-based motion from a clock binding and an event timestamp. It needs no tween objects,
never re-renders, and is interruption-safe: a new event just moves the timestamp.

```lua
local GuiService = game:GetService("GuiService")
local TweenService = game:GetService("TweenService")

local POP_TIME = 0.15

-- `now` is a binding of os.clock() set each frame; `resultAt` is when the action resolved.
local reduced = GuiService.ReducedMotionEnabled -- read from a hook that follows its changed signal
local popScale = now:map(function(time: number): number
	if reduced then
		return 1
	end
	local t = math.clamp((time - resultAt) / POP_TIME, 0, 1)
	return 1.15 - 0.15 * TweenService:GetValue(t, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
end)

-- e("UIScale", { Scale = popScale })
```

Outside React-Lua, the same idea is one per-frame loop that computes each value from the event
time and writes it to the instance.

- `TweenService:Create` on an Instance React renders is safe only for properties React does not
  set; otherwise the next render overwrites the tween. Prefer bindings. The same holds for any
  library that owns a property: animate through it, not around it.
- Per-frame work follows the project's performance guidance: one loop per surface, never one per
  element, and stop loops whose element is hidden.
- `CanvasGroup` costs memory (it renders its children to a texture). Use it for a group fade, not
  as a default container, and not on large or always-visible HUD areas.
- Particles and world effects (a death dissolve, a level-up burst) follow the project's performance
  guidance for the emitter rules; this file covers their timing and meaning.

## Check

Run `bash "${CLAUDE_SKILL_DIR}/scripts/ui-check.sh" <changed files>`, take the capture set from
[adapt.md](adapt.md#the-capture-set), then review the motion:

1. **Capture evidence for the interaction**, once with reduced motion off and once on (set it in the
   Roblox menu during the playtest; ask the user, since scripts cannot set it and captures do not
   show the menu; see [adapt.md](adapt.md#the-capture-set) step 3):
   - `video_capture` `{"datamodel_type": "Client", "is_start": true}`, perform the interaction (for
     example `user_keyboard_input` presses of the ability key), then `{"is_start": false}`. It
     returns file paths for the video, a manifest and frame times.
   - `screen_capture` at the key moments: before, first frame of motion, middle, settled.
   - Capture entrance and exit separately.
2. **Review it**, fresh. Spawn the `impeccable-roblox:roblox-ui-reviewer` agent (no forked history)
   with the prompt below; it drives Studio itself, so leave Studio alone while it runs. Without a
   subagent, step out of the build mindset and run the same checks yourself, and say the review was
   single-context.
3. **Act on the disposition.** recapture: fix the evidence and review again. fix: apply the fixes in
   one batch, recapture both modes, and have each fix scored resolved, partial or unresolved. ship:
   report it at the scope reviewed. Two rounds at most; stop when a round resolves nothing, and
   never call partial or unresolved motion smooth.

Reviewer prompt (fill the angle brackets; `<skill folder>` is the expanded path of the folder
holding this skill's `SKILL.md`):

```text
Motion review. Use this return format instead of your default one. You edit nothing.

Project root: <absolute path>. Studio id: <studio_id>.
Interaction: <exact steps to trigger it>. Region: <component and where it sits on screen>.
Motion thesis: <the four lines>. Read: <skill folder>/reference/animate.md and
<skill folder>/reference/craft-floor.md, and DESIGN.md's motion notes if any.

Capture your own evidence through the Roblox Studio MCP tools: a playtest, video_capture around the
interaction, and screen_capture at before, first motion frame, middle and settled; entrance and exit
separately; once with reduced motion off and once on (ask the lead to set it if you cannot reach
the Roblox menu). Leave Studio in Edit when done. Missing or wrong evidence means
disposition recapture.

Check, citing frames or times:
1. Continuity: jumps at the first or last frame, content swapping mid-motion, flicker, clipping,
   elements covering each other, a hit area that moves under the pointer, broken interruption (start
   it again mid-motion).
2. Craft: duration against distance and consequence (100-150 ms feedback, 150-300 ms state,
   300-500 ms panels, 500-800 ms one authored moment); exits faster than entrances; natural
   deceleration; one focal moment; input never waits on motion.
3. Reduced motion: spatial movement removed or much reduced while state and feedback stay visible.
   A shorter duration alone is not reduced motion.

Return: first line `disposition: ship|fix|recapture`, then exactly five sections: continuity, craft,
reduced_motion, material_fixes (ordered by impact, each citing evidence), keep (what must survive
the fixes). No praise or summary prose.
```
