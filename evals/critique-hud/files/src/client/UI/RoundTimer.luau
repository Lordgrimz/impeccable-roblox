--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local React = require(ReplicatedStorage.Packages.React)

local e = React.createElement

local function RoundTimer(): React.ReactNode
	local remaining, setRemaining = React.useState(0)

	React.useEffect(function()
		local heartbeat = RunService.Heartbeat:Connect(function()
			local endsAt = ReplicatedStorage:GetAttribute("RoundEndsAt")
			if typeof(endsAt) == "number" then
				setRemaining(math.max(0, math.ceil(endsAt - Workspace:GetServerTimeNow())))
			end
		end)
		return function()
			heartbeat:Disconnect()
		end
	end, {})

	return e("TextLabel", {
		Position = UDim2.fromOffset(16, 12),
		Size = UDim2.fromOffset(110, 40),
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundTransparency = 0.4,
		Font = Enum.Font.GothamBlack,
		Text = string.format("%d:%02d", remaining // 60, remaining % 60),
		TextColor3 = Color3.fromRGB(255, 255, 255),
		TextSize = 28,
	}, {
		Corner = e("UICorner", { CornerRadius = UDim.new(0, 6) }),
	})
end

return RoundTimer
