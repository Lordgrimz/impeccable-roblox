# animate

Use motion and sound so every action gets a clear answer, state changes are easy to follow, and the
moments players care about (a reward, a purchase, a level up) land as events. Motion without a job
is debt.

## When to use

- Feedback is missing, late or too subtle: a press, a hit, a miss, a cooldown ending.
- A state change or a panel appearing is hard to follow.
- A reward, purchase, level up, tier claim or rare drop passes as a log line instead of a moment.
- A currency or XP number jumps to its new value with no sense of gain.
- Existing motion feels slow, jittery, loops behind text, or ignores reduced motion.

Games want louder feedback than web pages: Roblox's guidance is that missing feedback leaves players
confused, and young children miss subtle cues. The rules in short (the evidence is in
[roblox-conventions.md](roblox-conventions.md#feedback-and-reward-moments)):
- every press has a visible pressed state and, where the project has UI sounds, a sound;
- rewards, purchases and level ups are staged (build-up, reveal, settle) and skippable;
- currency and XP count up;
- juice at medium strength, not none and not extreme;
- no idle motion behind text;
- reduced motion keeps the meaning.

## Steps

1. **Read the mode.** Operate (the HUD): motion is feedback and state only, and never delays input.
   Experience (death screen, round end, level up, rare drop reveal): staged moments carry the voice.
   Persuade (shop, offers, pass): press feedback on every control, and a staged moment for a
   purchase or claim once the server confirms it. Read: quick transitions only.
2. **Find the job.** Animate where motion would acknowledge an action, make a state change legible,
   keep continuity when something moves or appears, celebrate a reward, or point at the one thing
   waiting for the player. A static element is not a reason.
3. **Write the motion thesis** before code, in four lines:
   - **Moments:** each reward, purchase or level-up sequence, its beats, and how it is skipped.
   - **Continuity:** state or layout changes that need explaining.
   - **Feedback:** controls and results that need acknowledging, with their sounds.
   - **Budget:** what runs every frame and on how many instances.
   Moments take their feel from this game: a generic fade-and-rise is not a thesis.
4. **Choose the material by meaning.** Position and size for movement and relationship;
   transparency for appearing and fading; colour for state; `UIScale` for a press or a pop;
   `UIStroke` thickness or transparency for focus and readiness; `UIGradient` offset or rotation for
   energy; `CanvasGroup.GroupTransparency` to fade a whole group as one; particles for a reward
   burst. Each element gets one clear idea, not a stack of effects.
5. **Set timing and easing** (below). Exits faster than entrances. Natural deceleration
   (`Quint` or `Exponential`, `Out`) for state and panels. `Back`, `Out` suits a reward pop on an
   Experience or Persuade surface; never `Bounce`, `Elastic` or `Back` on the HUD.
6. **Design reduced motion** for every movement (below).
7. **Review the motion** with evidence (below), then hand off to `polish`.

### Timing

No published source gives timings for game UI; these are starting points, tuned by playing.

| Duration | Use |
|---|---|
| 0 ms | a pressed key or typed character appearing; input feedback never waits on animation |
| 100 to 150 ms | press feedback, a pop on a result |
| 150 to 300 ms | routine state changes, a control lighting up when ready |
| 300 to 500 ms | a panel opening, a layout change, a count-up for a small gain |
| 500 to 800 ms | one beat of a staged moment (the build-up, the reveal or the settle), a count-up for a large gain |

A result colour that holds about 0.5 s and fades over 0.4 s is long enough to read and short
enough not to block the next action. Use it as the house rhythm for results unless `DESIGN.md`
sets another.

### Press feedback

Every control the player presses answers at once:
- a pressed state of about 0.95 scale through a `UIScale` on an inner frame that holds the visuals,
  back to 1 on release;
- a sound on press, where the project has UI sounds (see [delight.md](delight.md) for the Audio
  API); on console, a soft sound on menu movement too;
- a disabled control still answers with a short cue (a grey flash, a soft error sound), never
  silence.

Keep the hit area still. Scale or fill a child, never the button's own `Size` or `Position`, or it
slides out from under the pointer and flickers. Every hover cue needs a gamepad-selected twin and a
touch-press twin, since touch and gamepad have no hover.

### Staged moments

A reward, purchase, level up or tier claim is an event in three beats:
1. **Build-up:** the box shakes, the card glows, the bar fills. The moment starts once the server
   confirms the grant, never before.
2. **Reveal:** the item itself, large, in its rarity colour and frame with the rarity word, and a
   sound. It shows exactly what the server granted.
3. **Settle:** the item flies to the inventory or the counter counts up, then the screen returns
   control.

Any press skips to the settled state, on every input. A moment that repeats often (the hundredth
common drop) is shorter than a rare one. Scale the moment to the reward: rarer means bigger.

### Count-ups

Currency and XP count up from the old value to the new one, on fixed-width digits (see
[typeset.md](typeset.md)), and always land exactly on the server's value. A new event mid-count
starts from the number on screen. A loss (spending coins) drops at once or counts down fast; it is
not celebrated.

### Juice at medium strength

Kao (2020) found that both no juice and extreme juice lowered play time and motivation compared
with medium or high juice. Medium means a scale punch, a colour flash, a sound and, on rewards, a
particle burst. Extreme means screen shake on routine presses, full-screen flashes for ordinary
actions, and effects stacked on everything. Big effects belong to big moments.

### Idle motion

Idle motion (a pulse, a shine sweep, rotating rays) is for the one thing waiting on the player, such
as a reward to claim. At most one per screen, never behind or under text, and it stops once the
player acts on it.

### Reduced motion

`GuiService.ReducedMotionEnabled` is the player's setting. When it is on, remove spatial movement
(sliding, scaling, shaking, camera moves, fly-to-inventory) and keep the meaning: fade instead of
move (`GroupTransparency`), or set the end state at once with the movement's duration at 0. Feedback
that confirms an action stays visible: a press still changes colour, a hit flash still flashes, it
just does not fly. A staged moment keeps its order (the reveal still reveals) as fades or cuts.
Count-ups may jump to the final value. Idle motion stops.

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
   300-500 ms panels, 500-800 ms per beat of a staged moment); exits faster than entrances; natural
   deceleration; every press has a visible pressed state and, where the project has UI sounds, a
   sound; reward and purchase moments are staged, skippable and start only after the server
   confirms the grant; count-ups land on the server's value; juice is medium, not none and not extreme; no
   idle motion behind text; input never waits on motion.
3. Reduced motion: spatial movement removed while state, feedback and the order of staged moments
   stay visible. A shorter duration alone is not reduced motion.

Return: first line `disposition: ship|fix|recapture`, then exactly five sections: continuity, craft,
reduced_motion, material_fixes (ordered by impact, each citing evidence), keep (what must survive
the fixes). No praise or summary prose.
```
