-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Giant Smithhammer: a lever removes a rock and brings it back.
local places = include("quests/places")

local ROCK, rock = 389, world.position(32780, 32231, 8)

on.use({
	position = world.position(32778, 32232, 8),
	run = function(use)
		if use.item:type() == places.LEVER then
			places.take(ROCK, rock)
			use.item:become(places.PULLED)
		elseif use.item:type() == places.PULLED then
			places.put(ROCK, rock)
			use.item:become(places.LEVER)
		else
			return false
		end
	end,
})
