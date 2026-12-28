-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Hellgate: a lever lowers and raises the bridge below it.
local places = include("quests/places")
local at = world.position

local BRIDGE, WATER = 5770, 622
local planks, ASHORE = world.between(at(32627, 31699, 10), at(32629, 31699, 10)), at(32630, 31699, 10)

on.use({
	position = at(32625, 31698, 11),
	run = function(use)
		local raises = places.find(BRIDGE, planks[1]) ~= nil
		for _, plank in ipairs(planks) do
			if raises then
				places.clear(plank, ASHORE)
				places.change(BRIDGE, WATER, plank)
			else
				places.change(WATER, BRIDGE, plank)
			end
		end
		use.item:become(use.item:type() == places.LEVER and places.PULLED or places.LEVER)
	end,
})
