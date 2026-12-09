--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local React = require(ReplicatedStorage.Packages.React)

local Remotes = require(ReplicatedStorage.Shared.Remotes)

local e = React.createElement

local LINE_LIFETIME = 6

type Props = {
	compact: boolean,
}

type Line = {
	id: number,
	killer: string,
	victim: string,
}

local function KillFeed(props: Props): React.ReactNode
	local lines, setLines = React.useState({} :: { Line })
	local maxLines = if props.compact then 3 else 5

	React.useEffect(function()
		local nextId = 0
		local connection = Remotes.KillFeed.OnClientEvent:Connect(function(killer: string, victim: string)
			nextId += 1
			local id = nextId
			setLines(function(current: { Line }): { Line }
				local updated = table.clone(current)
				table.insert(updated, 1, { id = id, killer = killer, victim = victim })
				return updated
			end)
			task.delay(LINE_LIFETIME, function()
				setLines(function(current: { Line }): { Line }
					local updated = {}
					for _, line in current do
						if line.id ~= id then
							table.insert(updated, line)
						end
					end
					return updated
				end)
			end)
		end)
		return function()
			connection:Disconnect()
		end
	end, {})

	local children: { [string]: React.ReactNode } = {
		Layout = e("UIListLayout", {
			HorizontalAlignment = Enum.HorizontalAlignment.Right,
			Padding = UDim.new(0, 6),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
	}
	for index, line in lines do
		if index > maxLines then
			break
		end
		children[`Line{line.id}`] = e("TextLabel", {
			LayoutOrder = index,
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.fromOffset(0, 22),
			BackgroundTransparency = 1,
			Font = Enum.Font.Gotham,
			RichText = true,
			Text = `<font color="#FF5A5A">{line.killer}</font>  eliminated  <font color="#FFFFFF">{line.victim}</font>`,
			TextColor3 = Color3.fromRGB(220, 220, 220),
			TextSize = 18,
			TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
			TextStrokeTransparency = 0.5,
		})
	end

	return e("Frame", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -16, 0, 72),
		Size = UDim2.fromOffset(360, 200),
		BackgroundTransparency = 1,
	}, children)
end

return KillFeed
