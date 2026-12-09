# delight

Add personality and celebration at the moments that earn it, through useful responses and details that only this game could have.

## When to use

- The game works but feels anonymous at its key moments.
- A moment the player cares about (a kill, a death, an ability coming ready, a level up, a first
  win) passes with no response.
- A reward, a purchase, a tier claim or a rare drop lands with no celebration.
- The user asks for juice, personality, game feel or polish of a moment.

On **Persuade** and **Experience** surfaces, personality can run through voice, motion and sound.
On **Operate** (the in-round HUD), keep delight to the meaningful moments: a kill, an ability coming
ready, the first win of a session. Reliability carries everything else. A moment that happens many
times per round must still feel good the hundredth time.

## Steps

1. Look for the openings:
   - effort worth acknowledging (a kill, a level up, a rare drop, the first win after joining);
   - waiting that can inform (a cooldown, a respawn, an intermission, a loading screen);
   - a first-use moment that can orient (see [onboard.md](onboard.md));
   - a setback that needs a fair response (a death, a failed purchase);
   - a response whose feel can express the game (a button press, a counter filling).
   Do not stage a celebration for an ordinary action.
2. Write one sentence: what the player should feel and why that belongs to this game. For example,
   "a level up should feel like a heavy door swinging open."
3. Pick the smallest thing that delivers it: a response to the action, a word in the game's voice,
   a motion with a recognizable feel, a sound, or a detail drawn from the game's world.
4. Read [craft-floor.md](craft-floor.md), then edit.
5. Play it twenty times in a row. If it grates by the tenth, cut it down.

## Roblox specifics

**Match intensity to how often it happens.** The hundredth kill gets a short, certain response.
The first win of a session can be bigger. A setback gets a clear, quick signal, never a mocking one.
Do not invent rewards, streaks or counts the server does not track; the UI shows server truth.

**Reward celebrations.** Claiming a tier, opening a reward, buying an item and levelling up are
events, not lines of text (see
[roblox-conventions.md](roblox-conventions.md#feedback-and-reward-moments)):
- Stage it in three beats, build-up, reveal and settle, as [animate.md](animate.md#staged-moments)
  describes. Any press skips it.
- Show the thing itself: the item large, ideally as a 3D model in a `ViewportFrame`, with its
  rarity colour, frame and word, and the amount next to its icon ("+500" with a coin).
- Scale the celebration to the reward: a common drop gets a pop and a sound, a legendary one gets
  the full sequence. Currency and XP count up on the counter.
- Celebrate a purchase only after the server has granted it, and end on the item.
- Medium juice: a burst, a sound, a scale punch. Not none, and not a screen that shakes and flashes
  for every coin.

**Never in the way.**
- A response must not delay or block input. If a control acts on press, keep it that way.
- A response on the HUD while the player can still act ends quickly and never covers the screen
  center.
- Nothing hides the touch controls while it plays.

**The game's voice.** Use the game's own words: the project's glossary if it has one, else the
words the game already shows players. Generic whimsy ("Oops!", "Awesome!") is worse than plain
words. See [clarify.md](clarify.md).

**Motion.** Drive it with a React binding or `TweenService` on the client, cleaned up with the
component (effect cleanup, or whatever cleanup helper the project uses, such as a Trove). See
[animate.md](animate.md). Per-frame work and particles follow the project's own performance
guidance if it has any. With `GuiService.ReducedMotionEnabled` on, keep the meaning with a color or
hold change instead of movement.

**Sound is half of game feel on Roblox.** Use the Audio API: an `AudioPlayer` wired with a `Wire`
to an `AudioDeviceOutput` for a sound that plays on the player's screen, not in the world. Keep
UI sounds short and dry, give every button press one (see [animate.md](animate.md#press-feedback)),
vary `PlaybackSpeed` a little on sounds that repeat (button presses, hits)
so they do not drill, and never loop a sound on the HUD. Roblox's volume setting applies; do not
work around it. `AudioPlayer` carries `Volume`, `PlaybackSpeed` and `Looping`.

**Touch and gamepad feel.** A short gamepad rumble through `HapticService` at a key moment can add
to it (support on phones unverified). Keep it brief, and give touch and keyboard an equivalent
visual cue so no input misses the moment.

**Details from this game's world.** Draw from what the game already is: its setting, its objects,
its materials, its sounds. A delight that a neighboring game could use unchanged is not specific
enough.

**Delight must not:**
- delay, block or cover the screen center, the anchor values or the touch controls;
- play sound the player cannot control, or loop;
- become unskippable or tiring on repeat;
- break on any input or with reduced motion;
- cost frame rate (check with the MicroProfiler, or the project's own performance guidance).

## Check

- Run `bash "${CLAUDE_SKILL_DIR}/scripts/ui-check.sh"`. Then run the project's formatter, linter
  and type checker if it uses them (StyLua, selene, luau-lsp).
- Take the capture set from [adapt.md](adapt.md#the-capture-set): phone, PC, console, and the largest text size,
  plus a short video of the moment, once with reduced motion on.
- The moment is specific to this game. The HUD stays fast and clear without it. A reward shows the
  item itself and can be skipped. Twenty repeats do not turn it into friction. It works muted, with
  reduced motion, and on every input.
- Then run [polish.md](polish.md).
