-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Devil Helmet: who stands on a tile keeps the grate of the sewer open.
-- The lever beyond opens the way to the helmet and locks everyone in.
local places = include("quests/places")
local at = world.position

local GRATE, grate = 435, at(32482, 32170, 14)
local plate = at(32468, 32119, 14)

on.step_in({
	position = plate,
	run = function(step)
		if step.creature:is_player() then
			places.put(GRATE, grate)
		end
	end,
})

on.step_out({
	position = plate,
	run = function()
		if #world.tile(plate):creatures() == 0 then
			places.take(GRATE, grate)
		end
	end,
})

local WALL_ACROSS, WALL = 1271, 1270

on.use({
	position = at(32600, 32105, 14),
	run = function(use)
		if use.item:type() ~= places.LEVER then
			return false
		end
		use.item:remove()
		places.put(WALL, at(32592, 32105, 14))
		places.put(WALL, at(32592, 32106, 14))
		for x = 32593, 32601 do
			places.take(WALL_ACROSS, at(x, 32104, 14))
		end
	end,
})
