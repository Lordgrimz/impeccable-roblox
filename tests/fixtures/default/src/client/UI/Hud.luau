--!strict
local React = require(game:GetService("ReplicatedStorage").Packages.React)

return function()
	return React.createElement("TextLabel", {
		Font = Enum.Font.Gotham,
		TextColor3 = Color3.new(1, 1, 1),
	})
end
