-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The six rooms of Goshnar, of the Soul War. What each fight does is still in
-- `data/global/scripts/quests/soul_war`.
local at = world.position
local DAY = 86400

world.boss_room({
	boss = "Goshnar's Malice", at = at(33709, 31599, 14),
	lever = at(33678, 31599, 14),
	places = world.between(at(33679, 31599, 14), at(33683, 31599, 14)),
	arrives = at(33710, 31605, 14),
	area = { 33699, 31590, 33718, 31607, 14 }, exit = at(33621, 31427, 10),
	level = 250,
})

world.boss_room({
	boss = "Goshnar's Spite", at = at(33743, 31632, 14),
	lever = at(33773, 31634, 14),
	places = world.between(at(33774, 31634, 14), at(33778, 31634, 14)),
	arrives = at(33742, 31639, 14),
	area = { 33734, 31624, 33751, 31640, 14 }, exit = at(33621, 31427, 10),
	level = 250,
})

world.boss_room({
	boss = "Goshnar's Greed", at = at(33746, 31666, 14),
	lever = at(33775, 31665, 14),
	places = world.between(at(33776, 31665, 14), at(33780, 31665, 14)),
	arrives = at(33747, 31671, 14),
	area = { 33737, 31658, 33755, 31673, 14 }, exit = at(33621, 31427, 10),
	level = 250,
})

world.boss_room({
	boss = "Goshnar's Hatred", at = at(33744, 31599, 14),
	lever = at(33772, 31601, 14),
	places = world.between(at(33773, 31601, 14), at(33777, 31601, 14)),
	arrives = at(33743, 31604, 14),
	area = { 33735, 31592, 33751, 31606, 14 }, exit = at(33621, 31427, 10),
	level = 250,
	monsters = {
		{ "Ashes of Burning Hatred", at = at(33743, 31599, 14) },
	},
})

world.boss_room({
	boss = "Goshnar's Cruelty", at = at(33856, 31866, 7),
	lever = at(33853, 31854, 6),
	places = world.between(at(33854, 31854, 6), at(33858, 31854, 6)),
	arrives = at(33856, 31872, 7),
	area = { 33847, 31858, 33864, 31874, 7 }, exit = at(33621, 31427, 10),
	level = 250,
	monsters = {
		{ "A Greedy Eye", at = at(33856, 31858, 7) },
	},
})

world.boss_room({
	boss = "Goshnar's Megalomania Purple", at = at(33710, 31634, 14),
	lever = at(33675, 31634, 14),
	places = world.between(at(33676, 31634, 14), at(33680, 31634, 14)),
	arrives = at(33710, 31639, 14),
	area = { 33701, 31626, 33719, 31642, 14 }, exit = at(33621, 31427, 10),
	level = 250, wait = 3 * DAY,
	monsters = {
		{ "Aspect of Power", at = at(33710, 31635, 14) },
	},
})
