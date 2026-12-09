# clarify

Rewrite on-screen words so a player knows what happened, what matters, and what to do next, in the time they have.

## When to use

- A label, message or prompt is vague, too long, or uses a word the game does not use.
- A key or button name is wrong for the player's device or keyboard layout.
- Text will be translated, or a new message is being added.

By surface mode: **Operate** (the in-round HUD) text is read mid-round in under a second, so one to
three words. **Read** (tutorial, help, settings) may use full sentences. **Persuade** (shop, Robux
offers) must be exact about what the player gets and what it costs, and never pushes. **Experience**
moments use the fewest words of all.

Many Roblox players are children (see [the test](roblox-conventions.md#the-test)). Write for the
youngest player on the main path, and let the picture carry what the words would.

## Steps

1. Read the whole path, not one string. For a kill, that might be the hit marker, the kill feed
   line, and the victim's death screen. Find: vague words, words the game does not use, missing
   next steps, inconsistent capitals, repeated messages, and text that breaks in translation.
2. For each state decide, in order: the one fact the player needs now, the action open to them,
   any context that changes their choice, and the tone.
3. Say each idea once. If the color, icon or position already says it, cut the words or make them add something.
   Count the words a player must read on the main path, before and after: the count should drop.
4. Read [craft-floor.md](craft-floor.md), then edit.
5. Read the result in context, on screen, at the largest text size.

## Roblox specifics

**Write for young players.** Roblox's docs say many younger players struggle with text-heavy
screens and ask for UI that is as visual as possible.
- Labels are one to three words, next to an icon: "Shop" with a bag, "Rewards" with a gift.
  Neither the word nor the icon alone, because on touch there is no hover tooltip to explain an icon.
- Numbers come with a picture: "500" next to a coin icon, not "You have 500 coins".
- Show the item or reward itself (an image, or a 3D model in a `ViewportFrame`) instead of
  describing it.
- Main-path text aims at about an eight-year-old's reading level: short, common words, one idea per
  line. This is a target, not a Roblox rule.
- No paragraphs on a game screen. Sentences belong on Read surfaces, and even there, short ones.

**Device-neutral verbs.** Copy that every player sees names the action, not the gesture: "Open",
"Get", "Claim", "Equip", or the action itself ("Dash"). "Click" is wrong on touch and gamepad, and
"Tap" is wrong on PC and console. When the device matters, show its own key name or button glyph
(below) instead of a verb.

**Use the game's own words, exactly.** The source is the project's glossary if it has one
(`GLOSSARY.md`, `CONTEXT.md`), else the words the game already shows players. Before writing, list
what the game calls its core things: a kill, a death, a round, its currency, its abilities. Keep
its verbs and its words to avoid. Do not mix synonyms ("Eliminated" on one screen, "Killed" on
another) unless the game already makes that distinction on purpose.

**Say what happened, then the way out.** A failed action usually has a cause the player can act on:
on cooldown, not enough currency, out of range, not your turn. If the server reports which one,
saying it ("Out of range") teaches the player more than a red flash. The server decides the result;
the UI only shows what it was told.

**Labels name the action.** "Dash", "Sprint", "Reload". Not the gesture ("Tap here") and not a
mystery icon on touch, where there is no hover tooltip to explain it. Abbreviations such as "RLD"
or "DEL" are worth checking against an icon or a full word.

**Show the right key for the device.** Do not hard-code a key badge such as "Q". Follow
`UserInputService.PreferredInput` (`KeyboardAndMouse`, `Gamepad`, `Touch`) and its change signal:

```lua
local key = UserInputService:GetStringForKeyCode(Enum.KeyCode.Q) -- "A" on an AZERTY keyboard
local padIcon = UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonX) -- for an ImageLabel
```

On touch, the button itself is the prompt; name the action, not a key. Do not branch on
`UserInputService.TouchEnabled`; the `touch-enabled` rule flags it, because a touch laptop or a
phone with a gamepad gets the wrong labels.

**Translation.** Text grows about 30% in many languages. Give labels `AutomaticSize` and test
with long strings. Write whole messages with named slots, not glued fragments, so a translator
can reorder them: one entry "{killer} eliminated {victim}", not "eliminated" between two names in
code. Use a `LocalizationTable` and `Translator:FormatByKey` for messages with values. Leave
`AutoLocalize` on for plain labels.

**Player text.** Anything one player wrote that others see goes through `TextService` filtering
on the server first. Display names are already filtered by Roblox.

**Purchases (Persuade).** Show the item, and put the Robux price on the Buy button itself. Roblox's
monetization rules forbid pressure toward its young players. Rewrite pushy copy into a plain next
step; Roblox's own examples:

| Not this | This |
|---|---|
| BUY BEFORE IT'S GONE! | Open Shop |
| GET IT NOW | View Item |
| LAST CHANCE, ACT NOW | See Price |

- Time left is accurate, comes from the server, and is worded neutrally ("Ends in 2d 4h"), never
  "Hurry" or "Only minutes left!".
- A "was" price is shown only when the item really sold at that price.
- Buy never reads like Claim, Close or Play: different words, and a different look (see
  [purchase honesty](roblox-conventions.md#purchase-honesty) for the full list).

An error says what failed and what to do ("Purchase did not go through. You were not charged.")
only when that is true. Never blame the player. Follow the project's own monetization guidance if
it has any.

**Confirmations.** Prefer undo to "Are you sure?". When a confirm is needed, the button names
the action ("Leave Round"), never "OK" or "Yes".

**Length.** Count words. A HUD message over three words is a sentence the player will not
finish mid-round. A label over three words on any game screen is a candidate for an icon.

## Check

- Run `bash "${CLAUDE_SKILL_DIR}/scripts/ui-check.sh"`. Then run the project's formatter, linter
  and type checker if it uses them (StyLua, selene, luau-lsp).
- Take the capture set from [adapt.md](adapt.md#the-capture-set): phone, PC, console, and the largest text size.
  For key prompts, check each of keyboard, gamepad and touch.
- Every term matches the project's glossary, or the words the game already shows players. Every
  message can be read in the time it is on screen. Long names and 30% longer text still fit. Each
  key prompt matches the device in use.
- Main-path labels are one to three words with an icon, numbers sit next to a picture, and no game
  screen holds a paragraph. Shared copy says neither "Click" nor "Tap".
- Purchase copy passes the wording table above, and the price is on the Buy button.
- The copy is as short as it can be without losing meaning or the way out. Then run [polish.md](polish.md).
