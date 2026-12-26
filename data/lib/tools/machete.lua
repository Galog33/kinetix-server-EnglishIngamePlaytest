-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Cuts grass, wild growth and reed.
local tools = include("tools/common")

local POFF = 3
local ACHIEVEMENT, GOAL = "Nothing Can Stop Me", 100

local crops = {
	[3696] = { into = 3695, achievement = ACHIEVEMENT, goal = GOAL },
	[3702] = { into = 3701, achievement = ACHIEVEMENT, goal = GOAL },
	[17153] = { into = 17151 },
	[30623] = tools.reed,
}
local growth = tools.set(2130, 3635, 10182, 30224)

return function(use)
	local target, tile = tools.item_of(use), tools.ground_of(use)
	if target and tile and growth[target:type()] then
		if target:remove() then
			world.effect(tile.position, POFF)
			use.player:count_toward(ACHIEVEMENT, GOAL)
		end
		return true
	end
	return tools.harvest(use, crops)
end
