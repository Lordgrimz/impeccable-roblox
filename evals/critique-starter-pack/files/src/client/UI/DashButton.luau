--!strict
local ContextActionService = game:GetService("ContextActionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local React = require(ReplicatedStorage.Packages.React)

local Remotes = require(ReplicatedStorage.Shared.Remotes)
local Theme = require(script.Parent.Theme)
local TouchLayout = require(script.Parent.TouchLayout)

local e = React.createElement

local ACTION = "Dash"

local function requestDash()
	Remotes.Dash:FireServer()
end

local function DashButton(): React.ReactNode
	local preferredInput, setPreferredInput = React.useState(UserInputService.PreferredInput)
	local cooldown, setCooldown = React.useState(0)

	React.useEffect(function()
		ContextActionService:BindAction(ACTION, function(_name: string, state: Enum.UserInputState)
			if state == Enum.UserInputState.Begin then
				requestDash()
			end
			return Enum.ContextActionResult.Sink
		end, false, Enum.KeyCode.Q)

		local inputChanged = UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function()
			setPreferredInput(UserInputService.PreferredInput)
		end)

		local heartbeat = RunService.Heartbeat:Connect(function()
			local readyAt = Players.LocalPlayer:GetAttribute("DashReadyAt")
			if typeof(readyAt) == "number" then
				setCooldown(math.max(0, readyAt - Workspace:GetServerTimeNow()))
			end
		end)

		return function()
			ContextActionService:UnbindAction(ACTION)
			inputChanged:Disconnect()
			heartbeat:Disconnect()
		end
	end, {})

	local ready = cooldown <= 0

	return e("TextButton", {
		Visible = preferredInput == Enum.PreferredInput.Touch,
		AnchorPoint = Vector2.new(1, 1),
		Position = TouchLayout.position("dash"),
		Size = UDim2.fromOffset(TouchLayout.BUTTON_SIZE, TouchLayout.BUTTON_SIZE),
		AutoButtonColor = false,
		BackgroundColor3 = if ready then Theme.color.abilityReady else Theme.color.surface,
		BackgroundTransparency = 0.1,
		FontFace = Theme.font.bold,
		Text = if ready then "Dash" else string.format("%.1f", cooldown),
		TextColor3 = if ready then Theme.color.surface else Theme.color.textMuted,
		TextSize = Theme.textSize.label,
		[React.Event.Activated] = requestDash,
	}, {
		Corner = e("UICorner", { CornerRadius = UDim.new(1, 0) }),
		Stroke = e("UIStroke", {
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Color = Theme.color.stroke,
			Thickness = 2,
		}),
	})
end

return DashButton
