---
type: llm
focus: last_message
weight: 1
---

The critique raises at least one of: the round timer placed in the top-left topbar area (RoundTimer.luau positions it at offset 16, 12, under Roblox's own buttons; GuiService.TopbarInset), the HUD ScreenGui turning safe-area insets off (ScreenInsets = None in Hud.luau, CoreUISafeInsets), or console and TV size (GuiService.ViewportDisplaySize).
