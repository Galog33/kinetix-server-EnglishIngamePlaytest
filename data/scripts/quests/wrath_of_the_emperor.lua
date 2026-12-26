-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Wrath of the Emperor.
local quests = include("tools/quests")

-- The way into the Lion's Den.
quests.want("shovel", {
	position = world.position(33222, 31100, 7),
	run = function(use)
		use.player:teleport(world.position(33223, 31100, 8))
	end,
})

-- Earth and wood of a sacred place, for the teleport to the Muggy Plains.
quests.want("shovel", {
	action_id = 8024,
	run = function(use)
		use.player:hand(11341)
		use.player:say("You dig out a handful of earth from this sacred place.")
	end,
})

quests.want("pick", {
	type = 11340,
	run = function(use)
		use.player:hand(11339)
		use.player:say("The cracked part of the table lets you cut out a large chunk of wood with your pick.")
	end,
})
