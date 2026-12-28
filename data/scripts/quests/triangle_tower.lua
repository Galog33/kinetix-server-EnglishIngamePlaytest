-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Triangle Tower: a lever opens a wall and closes it.
local places = include("quests/places")

local WALL, wall = 1270, world.position(32566, 32119, 7)

on.use({
	position = world.position(32573, 32121, 7),
	run = function(use)
		if use.item:type() == places.LEVER then
			places.take(WALL, wall)
			use.item:become(places.PULLED)
		elseif use.item:type() == places.PULLED then
			places.put(WALL, wall)
			use.item:become(places.LEVER)
		else
			return false
		end
	end,
})
