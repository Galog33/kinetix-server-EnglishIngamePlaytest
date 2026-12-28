-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Serpentine Tower: a lamp opens the wall to a lever, and the lever takes
-- away the magic walls below.
local places = include("quests/places")
local at = world.position

local WALL, HIDES, OPEN_FOR = 1345, at(33151, 32866, 8), 5 * 60

on.use({
	position = at(33151, 32861, 7),
	run = function(use)
		local opens = places.take(WALL, HIDES)
		world.effect(use.player:position(), opens and "red magic" or "poff")
		if opens then
			-- ASSUMED(15.40): that the wall comes back, and when.
			after(OPEN_FOR * 1000, function()
				-- Nobody stays shut in with the lever.
				places.clear(at(33152, 32866, 8), at(33150, 32866, 8))
				places.clear(HIDES, at(33150, 32866, 8))
				places.put(WALL, HIDES)
			end)
		end
	end,
})

local MAGIC_WALL, walls = 2129, world.between(at(33148, 32867, 9), at(33149, 32868, 9))

on.use({
	position = at(33152, 32866, 8),
	run = function(use)
		local opens = use.item:type() == places.LEVER
		for _, wall in ipairs(walls) do
			if opens then
				places.take(MAGIC_WALL, wall)
			else
				places.clear(wall, at(wall.x, 32869, 9))
				places.put(MAGIC_WALL, wall)
			end
		end
		use.item:become(opens and places.PULLED or places.LEVER)
	end,
})
