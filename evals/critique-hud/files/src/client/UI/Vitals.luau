--!strict
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local React = require(ReplicatedStorage.Packages.React)

local Theme = require(script.Parent.Theme)

local e = React.createElement

type Props = {
	compact: boolean,
}

local function useHealth(): (number, number)
	local health, setHealth = React.useState(100)
	local maxHealth, setMaxHealth = React.useState(100)

	React.useEffect(function()
		local connections: { RBXScriptConnection } = {}

		local function watch(character: Model)
			local humanoid = character:WaitForChild("Humanoid") :: Humanoid
			setHealth(humanoid.Health)
			setMaxHealth(humanoid.MaxHealth)
			table.insert(
				connections,
				humanoid.HealthChanged:Connect(function(value: number)
					setHealth(value)
				end)
			)
		end

		local player = Players.LocalPlayer
		if player.Character then
			task.spawn(watch, player.Character)
		end
		table.insert(connections, player.CharacterAdded:Connect(watch))

		return function()
			for _, connection in connections do
				connection:Disconnect()
			end
		end
	end, {})

	return health, maxHealth
end

local function useAmmo(): (number, number)
	local player = Players.LocalPlayer
	local ammo, setAmmo = React.useState(player:GetAttribute("Ammo") or 0)
	local maxAmmo, setMaxAmmo = React.useState(player:GetAttribute("MaxAmmo") or 0)

	React.useEffect(function()
		local changed = player.AttributeChanged:Connect(function(name: string)
			if name == "Ammo" then
				setAmmo(player:GetAttribute("Ammo") or 0)
			elseif name == "MaxAmmo" then
				setMaxAmmo(player:GetAttribute("MaxAmmo") or 0)
			end
		end)
		return function()
			changed:Disconnect()
		end
	end, {})

	return ammo, maxAmmo
end

local function Vitals(props: Props): React.ReactNode
	local health, maxHealth = useHealth()
	local ammo, maxAmmo = useAmmo()
	local fraction = if maxHealth > 0 then math.clamp(health / maxHealth, 0, 1) else 0
	local width = if props.compact then 220 else 320

	return e("Frame", {
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, -Theme.space.xl),
		Size = UDim2.fromOffset(width, 64),
		BackgroundTransparency = 1,
	}, {
		HealthBar = e("Frame", {
			Size = UDim2.new(1, 0, 0, 20),
			BackgroundColor3 = Theme.color.surface,
			BackgroundTransparency = 0.3,
		}, {
			Corner = e("UICorner", { CornerRadius = UDim.new(0, Theme.space.xs) }),
			Fill = e("Frame", {
				Size = UDim2.fromScale(fraction, 1),
				BackgroundColor3 = if fraction < 0.25 then Theme.color.danger else Theme.color.health,
			}, {
				Corner = e("UICorner", { CornerRadius = UDim.new(0, Theme.space.xs) }),
			}),
			Value = e("TextLabel", {
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				FontFace = Theme.font.bold,
				Text = tostring(math.ceil(health)),
				TextColor3 = Theme.color.text,
				TextSize = Theme.textSize.label,
			}),
		}),
		AmmoCounter = e("TextLabel", {
			AnchorPoint = Vector2.new(1, 1),
			Position = UDim2.fromScale(1, 1),
			Size = UDim2.new(0.4, 0, 0, 36),
			BackgroundTransparency = 1,
			FontFace = Theme.font.bold,
			Text = `{ammo} / {maxAmmo}`,
			TextColor3 = Theme.color.text,
			TextScaled = true,
			TextXAlignment = Enum.TextXAlignment.Right,
		}),
	})
end

return Vitals
