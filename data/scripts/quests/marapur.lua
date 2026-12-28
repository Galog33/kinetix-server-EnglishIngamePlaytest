-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The ways of Marapur: to the north temple and through the rooms of Timira,
-- whose portals open and close as the fight goes on.
local passages = include("quests/passages")
local at = world.position

passages.open({ position = at(33613, 32759, 9), to = at(33614, 32759, 8), effect = false })

local PORTAL = 35500
local ways = {
	{ at(33803, 32700, 7), at(33806, 32700, 8) }, -- from the city to the lever
	{ at(33802, 32700, 8), at(33804, 32702, 7) }, -- and back
	{ at(33790, 32678, 10), at(33810, 32699, 8) }, -- from the first room to the lever
	{ at(33787, 32699, 10), at(33790, 32706, 9) }, -- to the second room
	{ at(33788, 32708, 9), at(33810, 32699, 8) }, -- from there to the lever
	{ at(33804, 32704, 9), at(33810, 32705, 9) }, -- to the room of Timira
	{ at(33816, 32710, 9), at(33804, 32702, 7) }, -- from there to the city
}

on.step_in({
	type = PORTAL,
	run = function(step)
		if not step.creature:is_player() then
			return
		end
		for _, way in ipairs(ways) do
			if way[1] == step.position then
				step.creature:teleport(way[2])
				world.effect(way[1], "teleport")
				world.effect(way[2], "teleport")
			end
		end
	end,
})
