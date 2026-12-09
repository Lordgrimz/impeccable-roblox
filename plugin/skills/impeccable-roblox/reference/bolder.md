# bolder

Raise one named part of the UI to the confidence the rest of the game already has, without rebuilding anything else.

## When to use

- A screen or moment reads flat, safe or forgettable next to the rest of the game.
- The user names a target ("make the level up hit harder", "the shop header is timid").

Bolder mostly belongs to **Persuade** (shop, menus, Robux offers) and **Experience** (death screen,
round end, level up, rare drop reveal). On **Operate** (the in-round HUD), bolder means precision:
a sharper hierarchy, a more decisive anchor value, a cleaner result. It never means more effects on
the HUD. If the target is still undecided or the user wants a new look, that is [shape.md](shape.md).

## Steps

1. Pin the scope. Ask what the target is and what must stay untouched if either is unclear.
   "Everything else stays" is literal: do not restyle the neighbors.
2. Find why it reads flat. Usually the target skips moves the rest of the game already makes:
   the full-strength display size, the game's meaning colors, its motion, its density.
3. Bolder means bigger, brighter and more contrast on the one thing that matters, plus a staged
   moment where the target is a reward, purchase or level up (see [animate.md](animate.md)). The
   reflex to reject is making everything loud at once: if the target and its neighbors all gain
   size, color and effects, nothing leads.
4. Plan the move in the game's own vocabulary, then plan what quiets around it so the move reads.
   If everything gets louder, the target gets flatter.
5. Run the skeleton test: picture the target with no text. Does the structure alone still say
   what it is and why it matters? If it only works once the words return, the boldness is in the
   text size, not the design.
6. Read [craft-floor.md](craft-floor.md), then edit.

## Roblox specifics

**Use what the system already owns.** Pull from the token table in `DESIGN.md` (or the project's
theme module): the largest type role, the meaning colors, the radius and stroke the game uses.
Do not add a color, font, size or effect the table lacks. If the target truly cannot be bold with
what exists, stop and ask the user, naming the one token you would add and its job.

**Keep the meanings.** A bolder level up is more of its own color, more certain, more sudden. It is
never a new color. A bolder shop header must not borrow a hue that already means something else in
play (see [colorize.md](colorize.md)).

**Where the HUD can be bolder:**
- A result the player caused (a hit confirmation, an ammo count running low): a short scale punch
  done with a `UIScale` child, so the layout does not move. Size props would reflow siblings.
- A stronger contrast step between the anchor values and everything else, by making the rest quieter.
- A clean cut instead of a slow fade, if the fade is what makes it feel soft.

**Where Persuade and Experience can be bolder:**
- A shop panel whose headline uses the display role at full size, with real space around it.
- The best-value item or the primary action bigger than its neighbors, with more padding and full
  saturation (see [roblox-conventions.md](roblox-conventions.md#the-baseline)).
- A reward shown as the item itself, large, in its rarity color and frame, rather than described.
- Depth on the primary button: a contrasting container, a highlight, a shadow, a gradient.
- A death screen or round end that owns the screen for its moment, then gets out of the way.
- A rare drop reveal or tier claim that lands as a staged moment (build-up, reveal, settle) the
  player can skip, not a log line (see
  [roblox-conventions.md](roblox-conventions.md#feedback-and-reward-moments)).

**Time is a limit.** A moment on the HUD while the player can still act must finish before their
next action matters, and never cover the screen center. Moments while the player cannot act (a
death screen, a round end) can run until play resumes.

**Motion and reduced motion.** Drive the move with a React binding or `TweenService` on the
client; see [animate.md](animate.md), and the project's own performance guidance if it has any, for
per-frame work. When `GuiService.ReducedMotionEnabled` is on, keep the moment with a color, weight
or hold change instead of movement or scale.

**Sound** can make a moment bolder than any visual. See [delight.md](delight.md).

## Check

- Run `bash "${CLAUDE_SKILL_DIR}/scripts/ui-check.sh"`. Then run the project's formatter, linter
  and type checker if it uses them (StyLua, selene, luau-lsp).
- Take the capture set from [adapt.md](adapt.md#the-capture-set): phone, PC, console, and the largest text size,
  plus a short video of any moment that moves.
- Everything outside the target is unchanged. No new color, font or token appeared without the
  user agreeing. Controls in the target still work the same on every input. It still looks like
  this game, only surer of itself.
- Then run [polish.md](polish.md).
