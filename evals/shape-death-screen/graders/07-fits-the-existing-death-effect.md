---
type: llm
focus: last_message
weight: 1
---

The plan accounts for the existing death effect in src/client/Effects/DeathEffect.luau (the world desaturating over 0.4 s through a ColorCorrectionEffect) so the new screen does not cover, duplicate or fight it, for example by appearing after it or by adding no full-screen tint of its own.
