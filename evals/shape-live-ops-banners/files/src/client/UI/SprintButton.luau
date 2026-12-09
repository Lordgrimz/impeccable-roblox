--!strict
local ContextActionService = game:GetService("ContextActionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local React = require(ReplicatedStorage.Packages.React)

local Remotes = require(ReplicatedStorage.Shared.Remotes)
local TouchLayout = require(script.Parent.TouchLayout)

local e = React.createElement

local ACTION = "Sprint"
local ON_COLOR = Color3.fromRGB(255, 170, 0)
local OFF_COLOR = Color3.fromRGB(120, 120, 120)

local function isSprinting(): boolean
	return Players.LocalPlayer:GetAttribute("Sprinting") == true
end

local function toggleSprint()
	Remotes.SetSprinting:FireServer(not isSprinting())
end

local function SprintButton(): React.ReactNode
	local sprinting, setSprinting = React.useState(isSprinting())

	React.useEffect(function()
		ContextActionService:BindAction(ACTION, function(_name: string, state: Enum.UserInputState)
			if state == Enum.UserInputState.Begin then
				toggleSprint()
			end
			return Enum.ContextActionResult.Sink
		end, false, Enum.KeyCode.LeftShift)

		local changed = Players.LocalPlayer:GetAttributeChangedSignal("Sprinting"):Connect(function()
			setSprinting(isSprinting())
		end)

		return function()
			ContextActionService:UnbindAction(ACTION)
			changed:Disconnect()
		end
	end, {})

	return e("TextButton", {
		Visible = UserInputService.TouchEnabled,
		AnchorPoint = Vector2.new(1, 1),
		Position = TouchLayout.position("sprint"),
		Size = UDim2.fromOffset(TouchLayout.BUTTON_SIZE, TouchLayout.BUTTON_SIZE),
		BackgroundColor3 = if sprinting then ON_COLOR else OFF_COLOR,
		BackgroundTransparency = 0.2,
		BorderSizePixel = 0,
		Font = Enum.Font.GothamBold,
		Text = "Sprint",
		TextColor3 = Color3.fromRGB(255, 255, 255),
		TextScaled = true,
		TextStrokeTransparency = 0.6,
		[React.Event.Activated] = toggleSprint,
	}, {
		Corner = e("UICorner", { CornerRadius = UDim.new(0, 8) }),
	})
end

return SprintButton
