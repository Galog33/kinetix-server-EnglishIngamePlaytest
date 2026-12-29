-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Weakened Shlorg gets away from whoever fights it, as players tell.
-- ASSUMED(15.40): the places and how often are those of Canary.
local bosses = include("bosses")
local at = world.position

local PLACES = { at(33170, 31730, 9), at(33175, 31736, 9), at(33174, 31747, 9), at(33164, 31744, 9) }
local CHANCE, REACH = 6, 60 -- in 100, each second; and in tiles, for it to be at home

local function move_on(shlorg)
	after(1000, function()
		if not bosses.lives(shlorg) then
			return
		end
		local here = shlorg:position()
		if math.random(100) <= CHANCE and shlorg:target() and here:distance(PLACES[1]) <= REACH then
			world.effect(here, "teleport")
			shlorg:teleport(PLACES[math.random(#PLACES)])
			world.effect(shlorg:position(), "teleport")
		end
		move_on(shlorg)
	end)
end

on.born({ monster = "Weakened Shlorg", run = move_on })
