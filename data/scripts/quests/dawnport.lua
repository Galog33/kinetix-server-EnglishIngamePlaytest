-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Dawnport.
local quests = include("tools/quests")

local POFF, TELEPORT = 3, 11
local AMULET, SHELLS, WORMS = 21379, 21395, 3492
local LOST_AMULET, DIGS = "U10_55.Dawnport.TheLostAmulet", "quests.dawnport.digs"

-- The amulet Mr Morris lost lies on the beach.
-- ASSUMED(15.40): that the third time finds it, as told by players.
quests.want("shovel", {
	position = world.position(32099, 31933, 7),
	run = function(use, _, tile)
		local player = use.player
		if player:quest(LOST_AMULET) ~= 1 then
			return false
		end
		local digs = (player:data(DIGS) or 0) + 1
		if digs >= 3 then
			player:hand(AMULET)
			player:set_quest(LOST_AMULET, 2)
			player:set_data(DIGS, nil)
			player:message("You have found an ancient amulet. Strange engravings cover it. Maybe Morris can make them out.")
		else
			player:set_data(DIGS, digs)
			if digs == 1 then
				player:hand(SHELLS)
				player:message("You dig up sand and sea shells.")
			else
				player:hand(WORMS, math.random(10))
				player:message("You dig up some worms. But you are confident that you'll find the amulet here, somewhere.")
			end
		end
		world.effect(tile.position, POFF)
	end,
})

-- Cracks to the cave below.
quests.want("pick", {
	position = world.position(32099, 31930, 7),
	run = function(use, _, tile)
		if not tile:item(6298) then
			return false
		end
		local below = tile.position:offset(0, 0, 1)
		if use.player:teleport(below) then
			world.effect(below, TELEPORT)
		end
	end,
})
