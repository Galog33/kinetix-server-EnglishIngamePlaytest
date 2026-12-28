-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Djinn War, Efreet faction, mission 2: a tear of Daraman in a fountain of
-- the Marid.
local MISSION, TEAR = "U7_4.DjinnWar.EfreetFaction.Mission02", 3233

on.use({
	position = world.position(33109, 32530, 3),
	run = function(use)
		local player = use.player
		if player:quest(MISSION) ~= 1 then
			return false
		end
		player:set_quest(MISSION, 2)
		player:hand(TEAR)
		player:message("You have found a tear of daraman.")
	end,
})
