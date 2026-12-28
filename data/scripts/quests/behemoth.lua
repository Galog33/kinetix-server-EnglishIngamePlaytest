-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Behemoth Quest: a lever takes away the rocks before the treasure, until
-- the server opens again.
local places = include("quests/places")
local at = world.position

local ROCK = 1791

on.use({
	position = at(33290, 31715, 12),
	run = function(use)
		if use.item:type() ~= places.LEVER then
			return false
		end
		for x = 33295, 33299 do
			places.take(ROCK, at(x, 31677, 15))
		end
		use.item:become(places.PULLED)
	end,
})
