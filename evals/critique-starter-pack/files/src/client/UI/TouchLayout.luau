--!strict
local TouchLayout = {}

TouchLayout.BUTTON_SIZE = 40
TouchLayout.GAP = 8
TouchLayout.JUMP_CLEARANCE = 150
TouchLayout.BOTTOM_MARGIN = 24

export type Slot = "dash" | "sprint"

local COLUMN: { [Slot]: number } = {
	dash = 0,
	sprint = 1,
}

function TouchLayout.position(slot: Slot): UDim2
	local step = TouchLayout.BUTTON_SIZE + TouchLayout.GAP
	local x = -(TouchLayout.JUMP_CLEARANCE + COLUMN[slot] * step)
	return UDim2.new(1, x, 1, -TouchLayout.BOTTOM_MARGIN)
end

return TouchLayout
