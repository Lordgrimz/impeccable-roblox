# shape

Decide what a surface should be and how it should work, or choose a new look for the game, and
return a confirmed brief. Shape writes no game code.

## When to use

- A new surface: main menu, shop, inventory, leaderboard, tutorial, settings, death screen.
- A new look for the game or for one surface (a redesign).
- An open interaction question, such as how a gamepad player does something the design assumed a
  touch or a mouse for.
- Not for a narrow change inside a surface that already has its look: extend it directly.

## Steps

### 1. Discovery

Ask two or three related questions per round, then wait. One round is the default; a second only
when answers leave a real gap. State the likely answer and invite correction rather than asking
open questions about obvious facts. Never ask for colour values or a style "lane".

Round 1, purpose and player (pick the questions that change the result most):

- What is this surface for, and what must the player understand or do on it?
- Who reaches it (age range), in which moment (first join, mid-round, just died, between rounds),
  on which device?
- What does success look like, and how fast must it happen?
- What from this game's world should dress it: its palette, its icons, a title font, one detail?

Round 2, only if needed: the real content and its ranges (one player to a full server, short to
long display names, prices), the states that matter (first time, empty, loading, error, locked,
success), what must stay untouched, what would feel wrong even if it looked polished, and binding
constraints (Robux rules, server authority, the touch layout, performance).

### 2. Mode and job

Name the mode (Operate, Persuade, Read, Experience; see `SKILL.md`) and write the screen's job in
one sentence before any visual choice. The sentence names who plays (age range) and on what
screen, and says what the player must take in or do and within how long: "within a second of
dying, the player can name their killer and see how long until they respawn". No study gives these
numbers; this skill's targets are about a second for a HUD or an interruption such as a death
screen, and a few seconds for a menu. The test is that a playtester answers from the screen alone;
for a young audience, the nine-year-old test in
[roblox-conventions.md](roblox-conventions.md#the-test) is that playtester. On every surface the
look lends palette, icon style, type, density and one signature detail; controls and layout stay
the ones players already know.

### 3. Direction: only for a new look

Skip this inside an established look: inherit `DESIGN.md` and resolve only the new content,
hierarchy, states and how the addition joins its neighbours.

A look is established only when `DESIGN.md` records it as chosen. When the look you would inherit
comes only from the code (a theme module, the neighbouring components, or a `DESIGN.md` that marks
it incumbent), you have not been given a direction: name that look in the brief's Direction line
and make it an open decision for the user, keep it or explore two or three directions with the
steps below. Do not settle it yourself.

For a new look:

1. **Name the game's mechanism and scene in a sentence each.** Mechanism: the action the player
   repeats and what makes it tense or satisfying (landing the last hit, outrunning the storm,
   growing the farm between visits). Scene: who plays (age range), on what screen, in what light.
   Let the scene decide dark or light.
2. **Start from the Roblox baseline for this genre.** List the conventions players of this genre
   already know for this surface (see [roblox-conventions.md](roblox-conventions.md#the-baseline)):
   the red X close, gray disabled, lock and word for locked, prices with their icon, a shop as a
   grid of items with prices, a battle pass as a track of reward cards
   ([battle pass](roblox-conventions.md#battle-pass)), an offer as a card with the item, price and
   Buy ([offers](roblox-conventions.md#offers-and-event-banners)). Keep them. This structure is the
   same in every direction.
3. **Dress it from the game's world.** Palette, icon style, title font and one signature detail,
   drawn from the things players of this game know by heart (for a racing game, gauge needles and
   checkered flags; for a farming game, seed-packet colours and wooden signs). The dressing never
   changes the structure: a farming game's shop is still a grid of item cards with prices, and its
   seed-packet colours and wooden-sign title dress it.
4. **Pick two or three directions**: different dressings of the same conventional structure. At
   least one is the plain genre standard, offered as a real option. Make each concrete: palette
   roles (saturated where it matters: the primary action, rewards, rarity, currency), icon style,
   type voice (Builder Sans for body, and a heavy display face from Roblox's font library for
   titles), panel and button treatment (depth from strokes, highlights, gradients or shadows is
   allowed), the signature detail, and how it lands on the HUD, one piece of world UI and one menu.
5. **Mock them up for the user to pick.** Each mock-up is a quick sketch of the real surface in the
   project's UI code, rendered in Studio and captured at phone and PC sizes (the device steps in
   [adapt.md](adapt.md#the-capture-set)). Real fonts, real scale, real game state. Build sketches
   on a scratch branch or revert them after capturing; they never ship. Put every option in front of
   the user with equal care, the recommended one first. Recommend by audience: for a young audience,
   the one that is bright, icon-led and chunky enough to read on a phone. Never pick for the user.
   Without the Studio MCP server, describe each direction in words and say the mock-ups were not
   rendered.

### 4. Write the brief

The smallest brief that lets someone build without inventing:

1. **Job and player:** the job sentence with its deadline (step 2), who arrives (audience age
   range), in which moment and on which device, and the mode.
2. **Outcome:** the main task or action and what success looks like.
3. **Direction:** inherited from a `DESIGN.md` that records it as chosen; the look found in the
   code, named and left open for the user (see step 3); or the picked option: the conventions it
   keeps and its dressing (palette, icons, title font, signature detail).
4. **Scope:** fidelity, which surfaces, what stays untouched, explicit anti-goals.
5. **States and ranges:** real content ranges and every state that matters.
6. **Interaction and layout:** hierarchy, where it sits relative to the HUD and core UI, input
   paths for touch, gamepad and keyboard, feedback and transitions. For gamepad, say what is
   selected first (`GuiService.SelectedObject`) and how selection moves, or why nothing on the
   surface is selectable. Intent, not property values.
7. **Player settings:** how the surface holds up under the three settings players change in the
   Roblox menu.
   - Text size: at the largest `GuiService.PreferredTextSize`, text the player must read grows
     with the setting (`AutomaticSize`, `TextWrapped`) and the layout makes room. `TextScaled` and
     `UITextSizeConstraint` opt text out of the setting; name any text kept fixed and why.
   - Reduced motion: what replaces each movement when `GuiService.ReducedMotionEnabled` is true (a
     fade on `GroupTransparency`, or a snap), and nothing pulses or loops.
   - Background transparency: see-through panels multiply their `BackgroundTransparency` by
     `GuiService.PreferredTransparency`, and text keeps its contrast on the fully opaque panel.
   - Test all three from the Roblox menu during a playtest (see [adapt.md](adapt.md#the-capture-set)).
8. **Words to read:** the words a player must read on the main path, counted, and the icon or
   picture that carries each label.
9. **Purchase honesty**, if anything is sold: the price on the Buy button, Buy apart from and
   unlike Close, Claim and Play, time left accurate and from the server, no pressure copy, and
   `PolicyService` with odds for paid random items (see
   [purchase honesty](roblox-conventions.md#purchase-honesty)).
10. **Open decisions** a builder must not invent.

Use three to five bullets when the task is settled; the full structure only for multi-surface or
open work. A short brief still keeps the job's deadline, the audience, the player settings and,
when anything is sold, purchase honesty. Do not restate the conversation.

### 5. Confirm and stop

Present the brief and wait for a yes or one round of corrections. Then stop. When a new look was
picked, and only with the user's yes, record it in `DESIGN.md`: the direction, the token table and
the surface sections, replacing the "incumbent, not a chosen direction" status. Values go in the
theme module if the project has one, else in `DESIGN.md` (see "Where values live" in `SKILL.md`).

With nobody to answer (a headless run), mark every assumption, return the brief and stop.

## Roblox specifics

- Respect the game's terms (its glossary, or the words it already shows players): a new surface uses
  existing terms, and a new term is the user's call.
- Server authority binds the design: a shop shows prices from the server and grants nothing until
  the server confirms. Anything sold for Robux also follows Roblox's purchase rules
  ([purchase honesty](roblox-conventions.md#purchase-honesty)) and the project's own monetization
  guidance if it has any.
- Plan for every input from the start: a surface that works only with a mouse is not shaped.
- In-world surfaces get their rules from [world-ui.md](world-ui.md).

## Check

The brief was confirmed by the user, or its assumptions are marked. If mock-ups were captured, each
was looked at and the sketches are not in the final diff. Shape changes no game code, so `ui-check`
and the full capture set run when the brief is built, and a `shape`-led build ends with a finish
review by the `impeccable-roblox:roblox-ui-reviewer` agent (see
[critique.md](critique.md#separate-reviewer)).
