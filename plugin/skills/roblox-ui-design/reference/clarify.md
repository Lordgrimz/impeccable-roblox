# clarify

Rewrite on-screen words so a player knows what happened, what matters, and what to do next, in the time they have.

## When to use

- A label, message or prompt is vague, too long, or uses a word the game does not use.
- A key or button name is wrong for the player's device or keyboard layout.
- Text will be translated, or a new message is being added.

By surface mode: **Operate** (the in-round HUD) text is read mid-round in under a second, so one to
three words. **Read** (tutorial, help) may use full sentences. **Persuade** (shop, Robux offers)
must be exact about what the player gets and what it costs. **Experience** moments use the fewest
words of all.

## Steps

1. Read the whole path, not one string. For a kill, that might be the hit marker, the kill feed
   line, and the victim's death screen. Find: vague words, words the game does not use, missing
   next steps, inconsistent capitals, repeated messages, and text that breaks in translation.
2. For each state decide, in order: the one fact the player needs now, the action open to them,
   any context that changes their choice, and the tone.
3. Say each idea once. If the color, icon or position already says it, cut the words or make them add something.
4. Read [craft-floor.md](craft-floor.md), then edit.
5. Read the result in context, on screen, at the largest text size.

## Roblox specifics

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

**Purchases (Persuade).** Name the item and the Robux price on the same screen as the button.
An error says what failed and what to do ("Purchase did not go through. You were not charged.")
only when that is true. Never blame the player. Follow the project's own monetization guidance if
it has any.

**Confirmations.** Prefer undo to "Are you sure?". When a confirm is needed, the button names
the action ("Leave Round"), never "OK" or "Yes".

**Length.** Count words. A HUD message over three words is a sentence the player will not
finish mid-round.

## Check

- Run `bash "${CLAUDE_SKILL_DIR}/scripts/ui-check.sh"`. Then run the project's formatter, linter
  and type checker if it uses them (StyLua, selene, luau-lsp).
- Take the capture set from [adapt.md](adapt.md#the-capture-set): phone, PC, console, and the largest text size.
  For key prompts, check each of keyboard, gamepad and touch.
- Every term matches the project's glossary, or the words the game already shows players. Every
  message can be read in the time it is on screen. Long names and 30% longer text still fit. Each
  key prompt matches the device in use.
- The copy is as short as it can be without losing meaning or the way out. Then run [polish.md](polish.md).
