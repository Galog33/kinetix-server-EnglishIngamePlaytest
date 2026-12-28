-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Outlaw Camp, or Bright Sword Quest: fire carried by a power ring from
-- one lever to the next.
local findings, places = include("quests/findings"), include("quests/places")
local at = world.position

include("quests/passages").open({ position = at(32619, 32248, 6), to = at(32619, 32249, 8), effect = false })

local function turn(lever)
	lever:become(lever:type() == places.LEVER and places.PULLED or places.LEVER)
end

-- The oven in front of the passage.
local oven, aside = at(32623, 32188, 9), at(32623, 32189, 9)

on.use({
	position = at(32614, 32173, 9),
	run = function(use)
		local from, to = oven, aside
		if use.item:type() == places.PULLED then
			from, to = aside, oven
		end
		for _, kind in ipairs({ 2535, 2536 }) do
			local item = places.find(kind, from)
			if item then
				item:move_to(to)
			end
		end
		turn(use.item)
	end,
})

local POWER_RING, FIRE = 3050, 2118
local first, second = at(32594, 32214, 9), at(32613, 32220, 10)

on.use({
	position = at(32594, 32212, 9),
	run = function(use)
		local ring, wall = places.find(POWER_RING, first), places.find(1271, at(32604, 32216, 9))
		if use.item:type() == places.LEVER and ring and wall and ring:move_to(second) then
			wall:remove()
			world.effect(first, "teleport")
		end
		turn(use.item)
	end,
})

local BARREL, WALL, STONE = 2523, 1270, 1791
local behind, stone = at(32614, 32205, 10), at(32614, 32206, 10)

on.use({
	position = at(32616, 32222, 10),
	run = function(use)
		local ring, wall = places.find(POWER_RING, second), places.find(WALL, behind)
		local ready = ring and wall and places.find(STONE, stone) and places.find(BARREL, at(32614, 32209, 10))
		if use.item:type() == places.LEVER and ready and ring:remove(1) then
			places.put(FIRE, second)
			places.put(FIRE, at(32615, 32221, 10))
			wall:remove()
			places.change(STONE, WALL, stone)
		end
		turn(use.item)
	end,
})

findings.add({
	position = at(32620, 32198, 10),
	quest = "U6_4.OutlawCampQuest",
	inside = 2853,
	gives = { { 3295, 1 }, { 3039, 1 } },
	found = "You have found a bag.",
	empty = "The chest is empty.",
})
