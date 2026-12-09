# onboard

Get a new player to the moment that makes the game worth staying for, as fast as possible, by teaching through play instead of a lesson.

## When to use

- New players do not know what to do in their first minute.
- You add a first-run hint, a tutorial step, an empty state, or a help screen.
- A feature (an ability, a shop, a trade menu) is never found by the players who would use it.

Roblox players often join a round already in progress, with no tutorial and little patience. A
first run that stops them to read loses them. Onboarding on the HUD is **Operate**: one short hint
at the point of use. A help or rules screen is **Read**. A first-success moment can be **Experience**.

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
4. Design each hint as: one sentence, shown at the moment it applies, dismissed by doing the thing.
5. Read [craft-floor.md](craft-floor.md), then edit.
6. Play a fresh join on each device and time how long the first success takes.

## Roblox specifics

**Teach inside the round.** No separate tutorial mode and no modal panel that blocks movement or
input. Hints sit in the HUD or in the world, never over the screen center.

**Use the quiet seconds.** If the game has a moment where the player cannot act yet (a countdown
before a round, an intermission, a few protected seconds after spawning), that is the moment for
the first hint. It disappears on the player's first action.

**Point at the real thing.** A hint about an objective is clearest on the objective: a small marker
in the world, drawn under the rules in [world-ui.md](world-ui.md). Remove it once the player has
used it.

**Hint for the device in use.** Follow `UserInputService.PreferredInput`: "Press Shift to sprint" on
keyboard, "Tap Sprint" on touch, the button glyph on gamepad. If an action has no gamepad path, fix
that before writing a gamepad hint for it. Show key names with
`UserInputService:GetStringForKeyCode`, as in [clarify.md](clarify.md).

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
that cover the screen center or the touch controls, and explaining what a player is already doing.

## Check

- Run `bash "${CLAUDE_SKILL_DIR}/scripts/ui-check.sh"`. Then run the project's formatter, linter
  and type checker if it uses them (StyLua, selene, luau-lsp).
- Take the capture set from [adapt.md](adapt.md#the-capture-set): phone, PC, console, and the largest text size,
  with the first hint showing.
- Play a fresh join (cleared hint flags) on each device: the hint appears, matches the device,
  covers nothing needed, and disappears on the first action. A rejoin does not show it again.
- Then run [polish.md](polish.md).
