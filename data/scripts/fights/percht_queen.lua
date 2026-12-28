-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The room of the Percht Queen. Her fight is still in
-- `data/global/scripts/quests/the_percht_queens_island`.
local at = world.position
local MINUTE = 60

world.boss_room({
	boss = "The Percht Queen", at = at(33758, 31050, 9),
	lever = at(33790, 31097, 9),
	places = {
		at(33790, 31098, 9), at(33790, 31099, 9), at(33790, 31100, 9), at(33790, 31101, 9),
		at(33790, 31102, 9),
	},
	arrives = {
		at(33744, 31062, 8), at(33743, 31062, 8), at(33744, 31063, 8), at(33743, 31063, 8),
		at(33744, 31060, 8),
	},
	area = { 33742, 31048, 33772, 31076, 8, 9 }, exit = at(33790, 31104, 9),
	portal = at(33744, 31065, 8),
	time = 25 * MINUTE,
})
