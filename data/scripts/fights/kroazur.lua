-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Kroazur, who leads the nightmares under Feyrist, for one player at a time.
-- ASSUMED(15.40): that its lair is open to everyone who gets there, and the two
-- hours, were told by players (TibiaWiki); the ten minutes come from Canary.
local at = world.position
local MINUTE, HOUR = 60, 3600

world.boss_room({
	boss = "Kroazur", at = at(33591, 32305, 10), area = { 33571, 32285, 33611, 32325, 10 },
	alone = at(33619, 32304, 9), arrives = at(33591, 32315, 10), exit = at(33619, 32306, 9),
	portal = at(33591, 32321, 10),
	wait = 2 * HOUR, time = 10 * MINUTE,
	began = function(_, _, team)
		team[1]:message("You have ten minutes to kill and loot this boss, else you will lose that chance and will be kicked out.")
	end,
})
