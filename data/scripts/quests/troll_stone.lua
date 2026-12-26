-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- A stone in the way that comes back after a while.
local quests = include("tools/quests")

local POFF, STONE, BACK_AFTER = 3, 1772, 20

quests.want("pick", {
	position = world.position(32648, 32134, 10),
	run = function(_, _, tile)
		local stone = tile:item(STONE)
		if not stone or not stone:remove() then
			return false
		end
		world.effect(tile.position, POFF)
		after(BACK_AFTER * 1000, function()
			world.create(STONE, 1, tile.position)
		end)
	end,
})
