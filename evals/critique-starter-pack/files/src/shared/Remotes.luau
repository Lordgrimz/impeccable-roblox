--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local folder = ReplicatedStorage:WaitForChild("Remotes")

return {
	Dash = folder:WaitForChild("Dash") :: RemoteEvent,
	SetSprinting = folder:WaitForChild("SetSprinting") :: RemoteEvent,
	KillFeed = folder:WaitForChild("KillFeed") :: RemoteEvent,
}
