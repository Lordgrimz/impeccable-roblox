--!strict
local Theme = {
	color = {
		surface = Color3.fromRGB(24, 26, 32),
		surfaceRaised = Color3.fromRGB(44, 47, 56),
		text = Color3.fromRGB(240, 242, 245),
		textMuted = Color3.fromRGB(160, 165, 175),
		stroke = Color3.fromRGB(10, 11, 14),
		health = Color3.fromRGB(70, 200, 110),
		danger = Color3.fromRGB(230, 70, 70),
		abilityReady = Color3.fromRGB(80, 150, 255),
	},
	font = {
		regular = Font.fromEnum(Enum.Font.BuilderSans),
		bold = Font.fromEnum(Enum.Font.BuilderSansBold),
	},
	textSize = {
		label = 16,
		value = 24,
		display = 36,
	},
	space = {
		xs = 4,
		sm = 8,
		md = 12,
		lg = 16,
		xl = 24,
	},
}

return Theme
