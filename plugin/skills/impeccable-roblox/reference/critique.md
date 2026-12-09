# critique

A scored design review of one surface: a design assessment, then mechanical evidence, one report
that leads with what to fix first, then questions that decide the scope.

## When to use

- The user asks for a review, critique, audit or "what's wrong with this screen".
- Before `polish` on a surface nobody has reviewed.
- After a `shape`-led build, as the finish review (see [Separate reviewer](#separate-reviewer)).

## Steps

1. **Resolve the target** to component files and the in-game states that show them. "The health
   bar" is its component file(s) in its full, damaged, critical, healing and dead states. "The HUD"
   is every screen component mounted during a round. World UI (nameplates, signs, kiosks) is
   reviewed against [world-ui.md](world-ui.md) as well.
2. **Assessment A: design review.** Judgment, kept free of tool output: you lead and do A yourself,
   and finish it before any step-3 output exists, so the checker's list does not steer what you
   look for.
   - A separate reviewer costs several times the time and tokens, so use one only when the user
     asks for an independent review, for the finish review after a `shape`-led build, or when you
     wrote the surface yourself in this session and cannot look at it fresh. Then A is the
     reviewer's: see [Separate reviewer](#separate-reviewer).
3. **Assessment B: mechanical evidence**, only after A has returned.
   - `bash "${CLAUDE_SKILL_DIR}/scripts/ui-check.sh" <the target's files>` (no paths scans the
     `.ui-check` folders, or UI-looking files under `src/`). When it cannot run, search for its
     rules instead ([craft-floor.md](craft-floor.md#mechanical-floor-ui-check)) and list each hit
     as a finding, with the fix the rule names.
   - The layout probe from [adapt.md](adapt.md#the-capture-set) on each device in the capture set.
   - `get_console_output` for errors from the game's own scripts.
   An empty result says what was scanned; it is never "clean". Neither tool judges design.
4. **Synthesize** one report in the format below. Weave, do not concatenate: say where A and B
   agree, what B caught that A missed, and which B lines are false positives (an allow comment with
   a good reason, a probe `SMALL-TARGET` on a non-interactive frame).
5. **Deliver the report in chat**, in full. No file is written; `polish` reads the All findings
   table from this conversation. If the session ends, critique again.
6. **Ask the user**, last, in the same message. Two to four questions, each tied to named findings
   and each with two or three concrete options: which area first (for example "the ability
   buttons' locked state, or the kill feed's contrast"), whether a tonal mismatch was intended, how
   much to take on (top three, all P0 and P1, everything), anything off limits. Skip only when there
   are fewer than three Priority issues, and then print `Questions skipped: <count> priority issues`.
7. **After the answers**, list commands in priority order, each with the findings it closes
   (`layout: F2, F5 - Dash and Sprint overlap on Small`), only in the scope the user chose, ending
   with `polish`. Tell the user they can run them one at a time or all at once, and re-run
   `critique` afterwards to compare scores.

### Report format

First line, the method: `Method: single-context` or
`Method: separate reviewer (impeccable-roblox:roblox-ui-reviewer)`, and whether captures were taken.

0. **Fix these first.** Three to five lines, one per fix, each naming its finding IDs and why it
   comes first. The user asked what to fix; this answers it before anything else. Everything after
   it is the evidence.

1. **Design health.** The ten heuristics scored 0 to 4 in a table
   (`| # | Heuristic | Score | Key issue and the findings that earn the next point |`), then the
   total over the applicable maximum and its band. A heuristic that cannot apply is `n/a` with a
   reason, and the maximum drops by 4 (`24/32`, never `/40` over a partial set).
2. **Convention verdict.** Does the surface keep the structure players of this genre already know
   (see [Convention check](#roblox-specifics)), and is that structure dressed in this game's world
   (palette, icons, title font, one signature detail)? Would a nine-year-old on a phone know within
   seconds what it is and what to press? A familiar structure is a strength, not a lack of
   specificity; a theme that replaces it is a finding. Then the mechanical summary: ui-check counts
   by rule, probe findings per device.
3. **Overall impression.** What works, what does not, the single biggest opportunity.
4. **What's working.** Two or three specific things, and why they work.
5. **Priority issues.** The three to five that matter most, each as
   `[F3 · P1] <what>`, why it matters to the player, the concrete fix, and the command that fixes it.
6. **Persona red flags.** Per selected persona, what broke for them, naming exact elements.
7. **Minor observations.**
8. **Questions to consider.** Provocations that could unlock a better answer.
9. **All findings.** Every P0 to P2 finding, one row each:
   `| ID | P | Heuristic | Where (file:line or element) | What | Fix |`. P3 findings go in Minor
   observations, one line each, with their IDs. A finding is something a player would notice or a
   rule the code breaks, not every pixel that could differ. Past about 20 rows the surface needs
   `shape`, not a longer list: say so instead of adding rows.

Be direct and specific: "the Dash button's cooldown ring", not "some buttons". Say what is wrong
and why it hurts the player. Cut "consider exploring". If everything is important, nothing is.

## Roblox specifics

- Review the states a player actually meets: just spawned, mid-round, an ability on cooldown, low
  health, just scored, just died, respawning, round end, many players, one player.
- Captures must show real play, not an empty baseplate: a second player is often needed for
  nameplates and the kill feed (see [world-ui.md](world-ui.md), "Check", for starting one).
- The game's own words are the standard for heuristic 2: its glossary terms, or the words it
  already shows players, never a generic synonym the game does not use.
- Mid-round, the player is moving, aiming and tracking threats while holding the round's goal in
  mind. Anything else the HUD asks them to remember or decide competes with that. Weigh cognitive
  load with that.
- **The kid test.** Picture the surface handed to a nine-year-old on a phone
  ([roblox-conventions.md](roblox-conventions.md#the-test)). Count the words they must read on the
  main path, and find what they would press first. A surface that needs reading to use fails it.
- **Convention check.** List the conventions players of this genre know for this surface from
  [the baseline](roblox-conventions.md#the-baseline) (the red X close top right, gray for disabled,
  a lock icon and a word for locked, unaffordable prices in red, the Robux icon on prices, a premium
  stripe, a shop grid with prices, a battle pass track of reward cards, an offer card with the
  item, the price and Buy). Check each is kept. A theme that replaces a known structure is P1; a
  convention missing where it would help is P2.
- **Purchase honesty**, wherever anything is sold
  ([roblox-conventions.md](roblox-conventions.md#purchase-honesty)): the price is on the Buy
  button; time left is accurate, comes from the server and is worded neutrally; no pressure copy;
  Buy is never next to, or styled like, Close, Claim or Play; paid random items go through
  `PolicyService` and show their odds. See [Severity](#severity) for how to rank these.

## Check

The report has the method line, the fix-first list, all nine sections, every finding with an ID,
and ends with the questions or the skip line. A critique changes no code; when it leads to edits,
each command runs `ui-check` and the capture set from [adapt.md](adapt.md#the-capture-set).

## Rubric

### Severity

| P | Name | Meaning |
|---|---|---|
| P0 | Blocking | The player cannot do the task: cannot act, cannot see their result, a control is unreachable |
| P1 | Major | Real difficulty or confusion in a round; fix before release |
| P2 | Minor | Annoying, with a workaround |
| P3 | Polish | No real player impact |

Unsure between two? Would a player complain in the game's comments about it? Then it is at least P1.

Purchase UI is ranked by what it could do to a young player, not by how the screen looks:

- **P0:** pressure copy ("BUY BEFORE IT'S GONE!", "LAST CHANCE"), a fake, permanent or restarting
  timer or sale (a "was" price the item never sold at included), a Buy button next to or styled
  like Close, Claim or Play, and a paid random item with no odds or no `PolicyService` check.
- **P1:** no price on the Buy button, a dismiss that is hard to find or hit.

### Score bands

36 to 40 Excellent (ship), 28 to 35 Good, 20 to 27 Acceptable (needs work before players are
happy), 12 to 19 Poor, below 12 Critical. With `n/a` heuristics, use the percentage: 90% Excellent,
70% Good, 50% Acceptable, 30% Poor. Most real screens score 20 to 32. A 4 means genuinely excellent.

### Heuristics (0 to 4 each)

Score 0 none or broken, 1 rare or mostly failing, 2 partial with major gaps, 3 good with minor
gaps, 4 excellent everywhere.

1. **Visibility of system status.** Every press acknowledged at once; health, cooldowns, timers and
   currency readable at a glance; hits, kills, misses and failures unmistakable.
2. **Match with the player's world.** The game's own terms; icons and words a player already knows;
   the order things happen matches the order they are shown.
3. **Player control and freedom.** A way to cancel before committing; menus close with Back, B or
   Esc; nothing traps focus; mistakes cost little.
4. **Consistency and standards.** The same state looks the same everywhere (locked on every ability
   button); one button shape, one stroke style; Roblox conventions (jump bottom right, menu via
   Esc) left alone.
5. **Error prevention.** Controls disabled when they do nothing, and shown as such; no accidental
   taps on neighbours; no purchase without a clear confirm; Buy never beside or styled like Close,
   Claim or Play.
6. **Recognition over recall.** The player never has to remember a key, a rule or a state; the
   right key glyph is on screen for their input.
7. **Flexibility and efficiency.** Keyboard shortcuts and touch buttons both fast; keyboard and
   gamepad paths with no detours; a returning player skips what a new one needs.
8. **Readable at a glance, conventions kept.** A player reads the state and the next step in a
   second or two: icons with short labels, text on a backing or with a `UIStroke`, the one thing
   that matters loudest. The structures players know from other Roblox games stay (the red X close,
   a shop grid with prices, a battle pass track); the game's theme dresses them and does not replace
   them. On the HUD, nothing decorative competes with the world the player is watching.
9. **Recognize and recover from errors.** A failed action says why in plain words and the player
   can try again at once; failed purchases say what to do.
10. **Help.** Rules are learnable in play; help is in context, not in a wall of text.

`n/a` is allowed when a heuristic cannot apply, typically 7 and 10 on an Experience moment.

### Cognitive load checklist

Count failures: 0 to 1 low, 2 to 3 moderate, 4 or more critical.

- Single focus: the main task is not fighting other elements for attention.
- Chunking: information comes in groups of four or fewer.
- Grouping: related things sit together and share a treatment.
- Hierarchy: the most important thing is obvious at a glance.
- One decision at a time.
- Four or fewer visible options at any decision point.
- No memory bridge: nothing must be remembered from an earlier screen.
- Progressive disclosure: complexity appears when it is needed.

### Personas

Pick two or three per surface and walk each through the surface's main action.

- **Alex, competitive PC player.** Keyboard shortcuts at full speed, never reads instructions. Red
  flags: input that waits on animation, a key not shown or wrong for their layout, results that
  arrive late.
- **Jordan, nine years old, on a phone.** First time in the game, joined from the home page. Reads
  slowly and skips anything longer than a few words, takes labels literally, presses whatever looks
  brightest. Red flags: a paragraph, a word where a picture would do, icon-only controls,
  unexplained terms, targets under 44 px, a Buy that looks like Claim or Close, a timer that
  pushes, no sign of what to press first or why they died.
- **Sam, access needs.** Colour-blind, largest text size, reduced motion on, or gamepad only. Red
  flags: colour-only state, clipped text at Largest, movement that ignores reduced motion,
  unreachable or invisible focus.
- **Riley, stress tester.** Long display names, a full server fighting at once, respawning mid
  animation, spamming keys. Red flags: overflowing kill feed lines, stuck states, overlapping
  nameplates, lost input.
- **Casey, small-phone player.** Landscape on a small phone, one thumb on the stick, one on the
  action buttons. Red flags: targets under 44 px, controls under the other thumb, HUD covering the
  centre of the action.
- **Morgan, console on a couch.** TV three metres away, gamepad only. Red flags: small type, UI in
  the outer 5%, hover-only cues, no selection on open.

| Surface | Personas |
|---|---|
| In-round HUD | Alex, Casey, Sam |
| In-world UI | Alex, Riley, Morgan |
| Menus, shop and offers | Jordan, Casey, Morgan |
| Tutorial and help | Jordan, Sam |
| Dramatic moments and rewards | Jordan, Sam |

Jordan is the kid persona. Walk Jordan through any surface a young audience meets, whatever the
table says.

## Separate reviewer

Spawn the `impeccable-roblox:roblox-ui-reviewer` agent: a fresh context, no forked history, and it
edits nothing. It cannot resolve `${CLAUDE_SKILL_DIR}`, so pass the expanded path. Give it:

- the user's request, the surface name, its files and the states to see;
- the absolute paths of the project root, `DESIGN.md` and the glossary (or say there is none);
- the skill folder path (the folder holding this skill's `SKILL.md`), so it can read
  `reference/critique.md`, `reference/craft-floor.md`, `reference/roblox-conventions.md`,
  `reference/adapt.md` and `reference/world-ui.md`;
- the Studio id when it should take its own captures. Screenshots from `screen_capture` are not
  saved to disk, so a reviewer cannot see yours; it takes its own. Studio has one window, so do not
  touch Studio while it runs. Without the Studio MCP server, say so; it reviews from code and names
  what stays unproven;
- for a critique, nothing of your own: no ui-check output, no findings, no opinion, so its
  assessment stays independent;
- for a finish review only: the confirmed brief, the direction the user picked (its description and
  the mock-up captures you described), and the `ui-check` output for the changed files.

It returns findings F1, F2... in this file's rubric. Assessment B and the synthesis stay yours: run
step 3 after it returns and weave its findings with B's.

Act on a finish-review disposition: **recapture** fixes the evidence and reruns the full review;
**fix** applies the material findings in one batch, recaptures, and sends the same reviewer (or a
fresh one with the old findings) the new state to score each fix resolved, partial or unresolved;
**ship** is reported at the scope it covered. Two rounds at most, then put what remains in front of
the user. Never soften the reviewer's word.
