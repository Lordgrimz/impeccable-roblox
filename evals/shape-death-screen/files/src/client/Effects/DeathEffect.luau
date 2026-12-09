--!strict
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local DeathEffect = {}

local FADE_OUT = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

function DeathEffect.start()
	local grade = Instance.new("ColorCorrectionEffect")
	grade.Name = "DeathGrade"
	grade.Parent = Lighting

	local function onCharacter(character: Model)
		grade.Saturation = 0
		grade.Brightness = 0
		local humanoid = character:WaitForChild("Humanoid") :: Humanoid
		humanoid.Died:Once(function()
			TweenService:Create(grade, FADE_OUT, { Saturation = -1, Brightness = -0.15 }):Play()
		end)
	end

	local player = Players.LocalPlayer
	if player.Character then
		task.spawn(onCharacter, player.Character)
	end
	player.CharacterAdded:Connect(onCharacter)
end

return DeathEffect
