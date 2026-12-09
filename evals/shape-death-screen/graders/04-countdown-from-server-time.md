---
type: llm
focus: last_message
weight: 1
---

The plan drives the respawn countdown from a time the server owns (for example a server timestamp in an attribute read against Workspace:GetServerTimeNow(), or the server's respawn event), not from a client-only timer that guesses when the respawn happens.
