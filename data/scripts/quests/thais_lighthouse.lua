-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Thais Lighthouse: a lever for the ladder, another for the way to the
-- cyclopes and a tile that opens the stairs while someone stands on it.
local places = include("quests/places")
local LEVER, PULLED = places.LEVER, places.PULLED
local at = world.position

local FLOOR, LADDER, ladder = 351, 7767, at(32225, 32276, 8)

on.use({
	position = at(32227, 32278, 8),
	run = function(use)
		if use.item:type() == LEVER then
			places.change(FLOOR, LADDER, ladder)
			use.item:become(PULLED)
		elseif use.item:type() == PULLED then
			places.change(LADDER, FLOOR, ladder)
			use.item:become(LEVER)
		else
			return false
		end
	end,
})

local PORTAL = 1949
local portals = {
	{ at = at(32232, 32276, 9), to = at(32225, 32274, 10) },
	{ at = at(32225, 32276, 10), to = at(32230, 32276, 9) },
}

on.use({
	position = at(32225, 32285, 10),
	run = function(use)
		if use.item:type() == LEVER then
			for _, portal in ipairs(portals) do
				local item = places.put(PORTAL, portal.at)
				if item then
					item:lead_to(portal.to)
				end
			end
			use.item:become(PULLED)
		elseif use.item:type() == PULLED then
			for _, portal in ipairs(portals) do
				places.take(PORTAL, portal.at)
			end
			use.item:become(LEVER)
		else
			return false
		end
	end,
})

local GROUND, STAIRS, stairs = 429, 7767, at(32225, 32282, 9)
local PLATE, PRESSED, plate = 431, 430, at(32225, 32268, 9)

on.step_in({
	position = plate,
	run = function()
		places.change(GROUND, STAIRS, stairs)
		places.change(PLATE, PRESSED, plate)
	end,
})

on.step_out({
	position = plate,
	run = function()
		if #world.tile(plate):creatures() == 0 then
			places.change(STAIRS, GROUND, stairs)
			places.change(PRESSED, PLATE, plate)
		end
	end,
})
