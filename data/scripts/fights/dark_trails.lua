-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The bosses of Dark Trails. Whoever wins leaves by the portal that opens for
-- five minutes as they fall.
-- ASSUMED(15.40): the time to win; CipSoft never told of one.
local at = world.position
local MINUTE = 60

world.boss_room({
	boss = "Death Priest Shargon", at = at(33487, 32108, 9),
	unique_id = 30002,
	places = world.between(at(33583, 31844, 10), at(33587, 31844, 10)),
	arrives = at(33486, 32120, 9),
	area = { 33477, 32101, 33497, 32121, 9 }, exit = at(33583, 31844, 10),
	least = 5, wait = 0, time = 60 * MINUTE, time_after = 5 * MINUTE,
	monsters = {
		{ "Greater Death Minion", at = {
			at(33482, 32105, 9), at(33484, 32105, 9), at(33484, 32107, 9), at(33481, 32109, 9),
			at(33482, 32111, 9), at(33488, 32106, 9), at(33490, 32106, 9), at(33492, 32109, 9),
			at(33492, 32112, 9), at(33490, 32112, 9),
		} },
	},
})

world.boss_room({
	boss = "The Ravager", at = at(33487, 32079, 8),
	unique_id = 30001,
	places = world.between(at(33417, 32102, 10), at(33420, 32102, 10)),
	arrives = at(33487, 32087, 8),
	area = { 33477, 32069, 33497, 32089, 8 }, exit = at(33417, 32102, 10),
	least = 4, wait = 0, time = 60 * MINUTE, time_after = 5 * MINUTE,
	monsters = {
		{ "Greater Canopic Jar", at = { at(33486, 32081, 8), at(33488, 32081, 8), at(33486, 32083, 8), at(33488, 32083, 8) } },
	},
})
