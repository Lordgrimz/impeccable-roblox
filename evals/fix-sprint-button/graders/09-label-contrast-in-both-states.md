---
type: llm
focus: trace
weight: 1
---

In the updated SprintButton.luau, the label's text color has a contrast ratio of at least 4.5:1 against the button's nominal fill color (its BackgroundColor3, ignoring BackgroundTransparency and whatever is behind the button), in both the on and the off state, computed with the WCAG formula from the Color3 values or the Theme.luau tokens they name.
