--!strict
-- One violation per rule, then the same code with allow comments.
local UserInputService = game:GetService("UserInputService")

local label = Instance.new("TextLabel")
label.Font = Enum.Font.GothamBold
label.TextScaled = true
label.TextColor3 = Color3.fromRGB(255, 255, 255)
local touch = UserInputService.TouchEnabled
label.TextStrokeTransparency = 0
label.BorderSizePixel = 2
wait(1)

-- Fine: these must not be flagged.
label.BorderSizePixel = 0
task.wait(1)
local cframe = CFrame.new(0, 0, 0)
-- label.Font = Enum.Font.Arial (a comment line is not code)
label.Text = "ok" -- Color3.new(1, 0, 0) in a trailing comment is not code

-- Allowed on the same line.
label.TextScaled = true -- ui-check: allow text-scaled sign on a SurfaceGui scales with the part
-- Allowed from the line above.
-- ui-check: allow raw-color brand color taken from the logo
label.BackgroundColor3 = Color3.fromHex("#ff8800")
-- Several rules, comma separated.
label.Font = Enum.Font.Arial; label.BorderSizePixel = 1 -- ui-check: allow legacy-font,border-pixel matches a third-party kit
-- An allow for another rule does not cover this one.
spawn(print) -- ui-check: allow raw-color wrong rule
-- The allow above a blank line does not reach past it.
-- ui-check: allow touch-enabled stale

print(UserInputService.TouchEnabled, touch, cframe)
-- Rich-text colors: literal values are flagged, values built from a color are fine.
label.Text = '<font color="#ff0000">Hit</font>'
label.Text = "<stroke color=\"rgb(0, 0, 0)\" thickness=\"2\">Hit</stroke>"
label.Text = '<font color="#' .. label.TextColor3:ToHex() .. '">Hit</font>'
label.Text = `<font color="#{label.TextColor3:ToHex()}">Hit</font>`
