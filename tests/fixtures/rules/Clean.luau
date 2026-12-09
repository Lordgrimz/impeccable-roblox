--!strict
local Theme = require(script.Parent.Theme)

local label = Instance.new("TextLabel")
label.Font = Enum.Font.BuilderSansBold
label.TextSize = 18
label.TextColor3 = Theme.text
label.BorderSizePixel = 0
task.wait(0.1)

return label
