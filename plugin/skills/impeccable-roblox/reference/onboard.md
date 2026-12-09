# onboard

Get a new player to the moment that makes the game worth staying for, as fast as possible, by teaching through play instead of a lesson.

## When to use

- New players do not know what to do in their first minute.
- You add a first-run hint, a tutorial step, an empty state, or a help screen.
- A feature (an ability, a shop, a trade menu) is never found by the players who would use it.

Roblox players often join a round already in progress, with no tutorial and little patience, and
many are young enough to skip anything that looks like reading. A first run that stops them to read
loses them. Onboarding on the HUD is **Operate**: one visual hint at the point of use. A help or rules screen is **Read**. A first-success moment can be **Experience**.

## Steps

1. Name the moment that proves the game is worth staying for: the first kill in a shooter, the
   first cleared stage in an obby, the first sale in a tycoon, the first round won.
2. Name the least a player must learn to get there, in order. For a round-based shooter, for
   example:
   1. how to move and aim on their device;
   2. how to attack;
   3. how to tell an enemy from a teammate.
   Everything else (abilities, the shop, ranks) is taught later, when it matters.
3. Find where players get stuck: a failed action with no idea why, standing still at spawn, not
   finding a control that exists only on one input.
4. Design each hint visual first: an arrow, an outline or a trail on the real thing, with at most a
   few words. It shows at the moment it applies and stays until the player has done the step.
5. Read [craft-floor.md](craft-floor.md), then edit.
6. Play a fresh join on each device and time how long the first success takes.

## Roblox specifics

**Show, do not tell.** Roblox's onboarding-techniques doc teaches with visuals rather than text:
- an **arrow** pointing at the control or the place to go;
- an **outline** on the object to use (a `Highlight` in the world, a `UIStroke` on a button);
- a **dimmed background** around the one button to press in a menu, so everything else recedes.
  Do not dim the world mid-round; the player still has to see what is coming at them;
- a **trail** on the ground from the player to the goal (a `Beam` between two attachments).

Words, when there are any, are a short label on the arrow ("Shop"), never a sentence.

**A hint stays until the step is done.** Remove it when the player does the thing (enters the shop,
reaches the goal, uses the ability), not after a few seconds. A hint that times out teaches only the
players who were already fast.

**Timers are for stuck players.** A hint that waits on a timer is a second, stronger hint for a
player who has not done the step after a while: the arrow appears once the player has stood at
spawn for a stretch (pick the wait from playtests), or the outline starts to pulse. Never a timed
popup that every player sees.

**Teach across sessions.** The first session teaches the core loop and nothing else. The shop,
trading, rebirths or crafting are taught the first time they matter, which may be the second or
third time the player joins. Save which steps are done (see "Remember what was learned" below).

**Teach inside the round.** No separate tutorial mode and no modal panel that blocks movement or
input. Hints sit in the HUD or in the world, never over the screen center.

**Use the quiet seconds.** If the game has a moment where the player cannot act yet (a countdown
before a round, an intermission, a few protected seconds after spawning), that is the moment for
the first hint. It disappears when the player does what it shows.

**Point at the real thing.** A hint about an objective is clearest on the objective: a small marker
in the world, drawn under the rules in [world-ui.md](world-ui.md). Remove it once the player has
used it.

**Hint for the device in use.** Follow `UserInputService.PreferredInput`: the key's name in a key
badge on keyboard, the button glyph on gamepad, and an arrow at the on-screen button on touch. If an
action has no gamepad path, fix that before writing a gamepad hint for it. Show key names with
`UserInputService:GetStringForKeyCode` and glyphs with `GetImageForKeyCode`, as in
[clarify.md](clarify.md).

**Teach the rest when it applies.**
- After the first death, the death screen is already a lesson. One line on it can say why.
- After the first failed action: say why, if the server reports it (on cooldown, out of range).
- Abilities: a hint the first time one would help (Sprint when chased), not on join.

At most one hint on screen at a time. Never the same hint twice once it has been acted on.

**Remember what was learned on the server.** Nothing the client holds survives a rejoin.
The server already sees the events that matter (kills, rounds played, purchases), so it can mark a
hint as done from events it already handles and save that in player data, versioned so a rewritten
hint can show again. A hint that needs the client to report "dismissed" is a new remote: validate
and rate-limit it on the server. Follow the project's own player-data and remote-security guidance
if it has any. For a hint that only matters this session, client state is enough.

**Returning players** see no first-run hints. If a saved flag says they finished, skip it.

**Panels that do open** (help, rules, a shop):
- set `GuiService.SelectedObject` to the first button when it opens, or a gamepad player cannot
  use it, and clear it on close;
- close with the gamepad B button as well as a visible Close button;
- keep the round running behind it when the game is live.

**Empty states.** A kill feed with no lines needs nothing. A zero on the scoreboard is fine. An
inventory or shop with nothing in it says what will appear there and how to get it.

**Measure the funnel.** Join, first action, first success, second round. Roblox's
`rbx-instrument-analytics` skill covers `AnalyticsService` funnel events.

**Avoid:** walls of text on join, a "Skip" button for a tutorial that should not exist, hints
that cover the screen center or the touch controls, hints that time out before the step is done,
and explaining what a player is already doing.

## Check

- Run `bash "${CLAUDE_SKILL_DIR}/scripts/ui-check.sh"`. Then run the project's formatter, linter
  and type checker if it uses them (StyLua, selene, luau-lsp).
- Take the capture set from [adapt.md](adapt.md#the-capture-set): phone, PC, console, and the largest text size,
  with the first hint showing.
- Play a fresh join (cleared hint flags) on each device: the hint appears, matches the device,
  covers nothing needed, stays while you wait, and disappears once the step is done. A rejoin does
  not show it again.
- The kid test ([roblox-conventions.md](roblox-conventions.md#the-test)): with the words covered,
  each hint still shows what to do.
- Then run [polish.md](polish.md).
