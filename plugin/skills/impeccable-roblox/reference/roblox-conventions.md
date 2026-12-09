# The Roblox baseline

What Roblox players already know, and the test every screen must pass. Read this before `shape`,
`critique` and any new surface. The game's own world dresses this baseline: palette, icon style,
title font and one signature detail. The dressing never replaces it.

Each fact names its source. "Community practice" means a genre habit with no stated reason.
"Unverified" means no Creator Docs page confirms it.

## The test

A screen is good when it **fits a Roblox game and suits kids.**

- **Fits a Roblox game.** A player who has played other Roblox games knows what each part is and
  what it does without being taught. Players move between games all day, so a familiar pattern
  saves teaching (Roblox design-for-roblox, ui-ux-design).
- **Suits kids.** Among age-checked daily users, 35% are under 13 and 38% are 13 to 17 (Roblox
  newsroom, February 2026). Most play on phones. Roblox: "Many younger users struggle to read
  text-heavy interfaces", and "It's more important for your UI to be legible than aesthetically
  pleasing."

**The nine-year-old test.** Hand the screen to a nine-year-old on a phone. Within a few seconds
they know what the screen is and what to press, without reading a sentence. A Roblox UI designer
gives this test in a Roblox creator spotlight: "If my UI is good and I hand it to a 9-year-old, they
should pretty quickly understand what to do."

What follows from the test:

- **Convention first, theme second.** Start from what players of this genre already know, then
  dress it from the game's world.
- **Legible over pretty.** Text sits on a contrasting backing or has a `UIStroke`. No thin or
  decorative fonts.
- **Pictures before words.** Icons with one-to-three-word labels, the item or reward itself on
  screen, numbers next to a picture ("500" and a coin icon).
- **Bright where it matters.** Saturated color and size on the primary action, rewards, rarity and
  currency; muted tones on the rest. One thing per screen is loudest (Roblox: "Moderation is key").
- **Loud, clear feedback**, and **honest purchase UI** (sections below).

## The baseline

From Roblox's ui-ux-design page unless marked.

- **Close.** A red square button with a white X, in the top-right corner of the panel, in the same
  place on every panel. It is a full-size touch target, not a small mark.
- **Disabled.** Gray.
- **Locked.** A lock icon plus a word ("Locked", "Level 10"), not only a gray tint.
- **Prices.** The price sits with its currency icon. A price the player cannot afford shows in red,
  and the button says so in words too, because color is never the only signal.
- **Robux.** Prices in Robux use the Robux icon, not "R$". In Roblox's fonts, `utf8.char(0xE002)`
  draws the icon (unverified: no Creator Docs page found).
- **Premium.** Premium or paid rewards carry a colored stripe or frame.
- **Shops.** A grid of items, each with its picture and price (genre practice). The best-value item
  is bigger, with more padding.
- **Depth.** Buttons sit in a contrasting container. Highlights or shadows give depth.
- **Rarity** (community practice). Common gray, Uncommon green, Rare blue, Epic purple, Legendary
  gold or orange. The word always shows with the color.
- **Text over the world.** A white or light label with a dark `UIStroke`
  (`ApplyStrokeMode = Contextual`), or a contrasting backing panel. The stroke is the common
  pattern, and it has a reason: the 3D scene behind the text changes every frame (Roblox
  choose-an-art-style).
- **Reserved space.** The top bar, the thumbstick (bottom left), the jump button (bottom right),
  chat and the player list belong to Roblox. Read or tapped UI uses
  `ScreenInsets = CoreUISafeInsets`. On a TV, essential UI stays out of the outer 5% (Roblox
  console-guidelines).
- **Every input.** Every action works with touch, gamepad and keyboard, and shows the glyph for the
  device in use (`UserInputService:GetImageForKeyCode`). Menus move with four directions plus select
  and back (Roblox console-guidelines).

**A theme never replaces a structure players know.** A shop stays a grid of items with prices. A
battle pass stays a track of reward cards. An offer stays a card with the item, the price and Buy.
A world themed as a farm, a city or space changes the palette, the icons, the title font and one
signature detail; it does not turn the pass into a map or the offer into a ticket.

## Battle pass

From Roblox's season-pass-design page.

- **Two clear tracks.** Free and premium, told apart at a glance. Premium rewards carry the premium
  stripe or frame.
- **One card per tier**, with the reward pictured on it. The final reward is shown large, ideally as
  a 3D model in a `ViewportFrame`.
- **Where the player stands.** The current tier, XP to the next tier, and an accurate time left.
- **Claim.** A Claim button on each reward that is ready. A badge on the pass's entry button while
  rewards wait; it clears once they are claimed.
- **Entry.** A large, colorful entry button.
- **Size.** About 10 tiers, a one-month season, at least a week between seasons.
- **Claim is not Buy.** Buying the premium track looks different from Claim and sits apart from it.

The page also says the timer creates urgency. Roblox's monetization rules forbid pressure toward
minors, so show the accurate time left in neutral words ("12 days left") and nothing more.

## Offers and event banners

No Roblox page covers these; the rules below come from the baseline and purchase honesty.

- **The thing itself.** The item or reward is pictured; a bundle shows each item.
- **A short title**, a few words.
- **One tag at most**, one to three words ("LIVE EVENT", "NEW").
- **Time left**, accurate and from the server, in neutral words.
- **One primary action**, with the price on it ("99" and the Robux icon). An event banner's action
  needs no price ("Play", "Go").
- **Dismiss** is the red X in the top-right corner of the card.
- **Placement.** A corner or a strip along the top, clear of the top bar, the thumbstick and the
  jump button. On a phone it never covers the play area while the player is playing.

## Purchase honesty

Most players are minors, and Roblox's monetization rules forbid pressure toward them. These are
**bans**:

- Fake timers, timers that restart when they reach zero, and sales that never end.
- Pressure copy: urgency, scarcity, guilt or shouting ("Don't miss out!", "Only today!").
- Buy next to, or styled like, Claim, Close or Play. Buy has its own color and place; a player who
  means to close, claim or play never lands on it.
- A Buy button without its price. The price is on the button.
- A paid random item without a `PolicyService` check (`GetPolicyInfoForPlayerAsync`,
  `ArePaidRandomItemsRestricted`) and the odds shown before purchase.
- A crossed-out "was" price the item never really sold at.

Roblox's monetization page gives replacement wording:

| Instead of | Write |
|---|---|
| BUY BEFORE IT'S GONE! | Open Shop |
| GET IT NOW | View Item |
| LAST CHANCE, ACT NOW | See Price |

Confusing button layouts that led players into unwanted purchases were part of the US Federal Trade
Commission's 2022 case against Epic Games, settled for $245 million.

## Feedback and reward moments

Roblox's ui-ux-design page: "Missing feedback leaves players confused."

- **Every press shows.** A visible pressed state, about 0.95 scale on an inner frame so the hit area
  stays still (see [animate.md](animate.md)), plus a sound where the project has UI sounds. On
  console, menu movement makes a sound too.
- **Progress shows.** Bars fill and currency and XP count up to the new value.
- **Rewards, purchases and level-ups are staged moments**: a build-up, the reveal (with the rarity
  frame), and a settle. One press skips to the end. The moment plays after the server confirms the
  grant, never before.
- **Medium juice.** Kao (2020) found that both no juice and extreme juice lowered play time and
  motivation compared with medium or high juice (from the abstract).
- **Nothing moves behind text.** Idle motion, particles and shine stay off anything the player must
  read.
- **Reduced motion keeps the meaning.** With `GuiService.ReducedMotionEnabled`, movement becomes a
  fade or a snap; the reward is still revealed and the press still shows.

## Numbers

| What | Value | Source |
|---|---|---|
| Touch target | at least 9×9 mm; young children about 2×2 cm; at least 44 px (UI offset) as the floor | Roblox choose-an-art-style; NN/g children's UX studies; Apple Human Interface Guidelines |
| Body and label text | `TextSize` at least 18 on phone and PC; at least 26 at 1080p on console (Large); nothing a player must read below 14 | Xbox Accessibility Guideline 101; Epic's Fortnite mobile UI guidance; Roblox DevForum post on text size (community) |
| Contrast | 4.5:1 body, 3:1 large text and icons; measured on the worst spot behind the text | Xbox Accessibility Guideline 102 |
| TV | essential UI out of the outer 5%; density like a phone, not a desktop; at most 6 presses edge to edge; viewing distance 8 to 10 ft | Microsoft "Designing for Xbox and TV"; Roblox console-guidelines |
| Phone | 5 to 6 controls visible at once; menus 1 to 2 levels deep | Epic's Fortnite mobile UI guidance |
| Top bar | 58 px in the current client (36 px before); use `CoreUISafeInsets` and `GuiService.TopbarInset`, not a number | Roblox client code (unverified: no Creator Docs page states it) |
| Jump button | 70 px when the screen's short side is 500 px or less, else 120 px | Roblox PlayerModule code (unverified: no Creator Docs page states it) |
| Season pass | about 10 tiers, a one-month season, at least a week between seasons | Roblox season-pass-design |
| Audience | 35% under 13, 38% aged 13 to 17, among age-checked daily users (February 2026) | Roblox newsroom |

## Fashion, not rules

These are common in Roblox games, and no source gives a reason for them. They signal "this is a
Roblox game" and players know them. Each is **allowed, never required, never refused**:

- thick outer strokes on panels;
- gradients that darken toward the bottom of buttons;
- drop shadows made of stacked strokes;
- rounded cartoon display fonts for titles;
- a rail of buttons down one side of the screen;
- red dot badges, used only for something the player can act on, and cleared once seen.

Only the stroke on text has a stated reason: legibility over the world (see
[The baseline](#the-baseline)).

## Sources

Roblox:

- https://create.roblox.com/docs/production/game-design/design-for-roblox
- https://create.roblox.com/docs/production/game-design/ui-ux-design
- https://create.roblox.com/docs/tutorials/curriculums/user-interface-design/choose-an-art-style
- https://create.roblox.com/docs/ui/position-and-size
- https://create.roblox.com/docs/production/publishing/console-guidelines
- https://create.roblox.com/docs/production/monetization
- https://create.roblox.com/docs/production/game-design/season-pass-design
- https://create.roblox.com/docs/production/game-design/onboarding-techniques
- https://create.roblox.com/docs/production/publishing/accessibility
- https://devforum.roblox.com/t/3074034 (a Roblox engine UI designer on reserved zones)
- https://devforum.roblox.com/t/creator-spotlight-how-unroot-designs-ui-for-marbles-mermaids-and-more/3077233
  (the nine-year-old test)
- Roblox newsroom, February 2026 (audience by age)

Platforms and research:

- https://learn.microsoft.com/en-us/gaming/accessibility/xbox-accessibility-guidelines/101 (also
  102, 103, 112 and 117)
- https://learn.microsoft.com/en-us/windows/apps/design/devices/designing-for-tv
- https://developer.apple.com/design/human-interface-guidelines/game-controls
- https://www.nngroup.com/articles/kids-cognition/ and
  https://www.nngroup.com/articles/children-ux-physical-development/
- https://deconstructoroffun.com/blog/2022/6/4/battle-passes-analysis
- Kao, D. (2020), on the effects of juiciness in games (abstract only)
- Epic Games, Fortnite mobile UI guidance
- US Federal Trade Commission, settlement with Epic Games (2022)
