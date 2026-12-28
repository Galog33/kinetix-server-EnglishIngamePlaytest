-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Around Rathleton: the portal that follows the magistrate, and the dive to the
-- seacrest grounds.
local passages = include("quests/passages")
local at = world.position

-- ASSUMED(15.40): on the official servers the votes of the citizens open one of
-- the three each week. Until there is an election here, each day has its own.
local MINOTAURS, GOLEMS, CATACOMBS = at(31254, 32604, 9), at(31061, 32605, 9), at(33459, 31715, 9)
local by_day = { -- 1 is Sunday
	CATACOMBS, MINOTAURS, CATACOMBS, GOLEMS, CATACOMBS, CATACOMBS, MINOTAURS,
}

passages.open({
	position = at(33669, 31887, 5), effect = "green rings",
	to = function()
		return by_day[date("*t").wday]
	end,
	passed = function(player)
		player:say("Slrrp!")
	end,
})

local HEAD, HELMETS = 1, { [5460] = true, [11585] = true, [13995] = true }

on.step_in({
	position = at(33545, 31859, 7),
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		end
		local helmet = player:worn(HEAD)
		if helmet and HELMETS[helmet:type()] then
			player:teleport(at(33552, 31775, 13))
			player:message("You enter the seacrest ground.")
		else
			player:teleport(at(33544, 31861, 7))
			player:message("You must wear an underwater exploration helmet in order to dive.")
		end
	end,
})
