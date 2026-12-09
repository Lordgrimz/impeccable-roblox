--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local React = require(ReplicatedStorage.Packages.React)

local DashButton = require(script.Parent.DashButton)
local KillFeed = require(script.Parent.KillFeed)
local RoundTimer = require(script.Parent.RoundTimer)
local SprintButton = require(script.Parent.SprintButton)
local Vitals = require(script.Parent.Vitals)

local e = React.createElement

local function Hud(): React.ReactNode
	local compact = UserInputService.TouchEnabled

	return e("ScreenGui", {
		ResetOnSpawn = false,
		ScreenInsets = Enum.ScreenInsets.None,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	}, {
		RoundTimer = e(RoundTimer),
		Vitals = e(Vitals, { compact = compact }),
		KillFeed = e(KillFeed, { compact = compact }),
		Dash = e(DashButton),
		Sprint = e(SprintButton),
	})
end

return Hud
