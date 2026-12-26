-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Treasure Island: sand that opens for who brings a map of pirates. The map
-- is used up.
local tools, quests = include("tools/common"), include("tools/quests")

local POFF = 3
local MAP, SAND, HOLE, OPEN_FOR = 5090, 5730, 5731, 20

quests.want("shovel", {
	type = SAND,
	run = function(use, sand, tile)
		local player = use.player
		if player:carries(MAP) < 1 or not player:take(MAP) then
			return false
		end
		tools.change_for(OPEN_FOR, sand, HOLE)
		player:count_toward("Slim Chance", 100)
		world.effect(tile.position, POFF)
	end,
})
