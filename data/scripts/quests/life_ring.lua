-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Life Ring below Thais: two levers put up the same bridge and take it
-- down, with whoever stands on it brought to the side.
local places = include("quests/places")
local at = world.position

local WATER, BRIDGE, SIDE = 4610, 5770, at(32409, 32231, 10)
local levers = { at(32414, 32252, 10), at(32413, 32230, 10) }

on.use({
	position = levers,
	run = function(use)
		local kind = use.item:type()
		if kind ~= places.LEVER and kind ~= places.PULLED then
			return false
		end
		local is_up = places.find(BRIDGE, at(32410, 32231, 10)) ~= nil
		for x = 32410, 32412 do
			for y = 32231, 32232 do
				local place = at(x, y, 10)
				if is_up then
					for _, creature in ipairs(world.tile(place):creatures()) do
						creature:teleport(SIDE)
					end
					places.change(BRIDGE, WATER, place)
				else
					places.change(WATER, BRIDGE, place)
				end
			end
		end
		use.item:become(kind == places.LEVER and places.PULLED or places.LEVER)
	end,
})
