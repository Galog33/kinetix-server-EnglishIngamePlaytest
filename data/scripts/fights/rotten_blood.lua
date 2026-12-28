-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The bosses of Rotten Blood.
local at = world.position
local HOUR = 3600

world.boss_room({
	boss = "Bakragore", at = at(33044, 32394, 15),
	lever = at(33079, 32398, 15),
	places = world.between(at(33078, 32398, 15), at(33074, 32398, 15)),
	arrives = at(33044, 32407, 15),
	area = { 33034, 32389, 33053, 32410, 15 }, exit = at(34107, 32048, 13),
	level = 250, wait = 68 * HOUR,
})

world.boss_room({
	boss = "Chagorz", at = at(33044, 32361, 15),
	lever = at(33079, 32367, 15),
	places = world.between(at(33078, 32367, 15), at(33074, 32367, 15)),
	arrives = at(33044, 32373, 15),
	area = { 33034, 32357, 33052, 32376, 15 }, exit = at(34093, 32007, 14),
	level = 250,
})

world.boss_room({
	boss = "Ichgahal", at = at(33008, 32333, 15),
	lever = at(32979, 32333, 15),
	places = world.between(at(32978, 32333, 15), at(32974, 32333, 15)),
	arrives = at(33004, 32341, 15),
	area = { 32998, 32326, 33018, 32343, 15 }, exit = at(34120, 31980, 14),
	level = 250,
})

world.boss_room({
	boss = "Murcion", at = at(33009, 32362, 15),
	lever = at(32979, 32365, 15),
	places = world.between(at(32978, 32365, 15), at(32974, 32365, 15)),
	arrives = at(33009, 32371, 15),
	area = { 32999, 32359, 33019, 32376, 15 }, exit = at(34093, 31980, 14),
	level = 250,
})

world.boss_room({
	boss = "Vemiath", at = at(33044, 32332, 15),
	lever = at(33079, 32333, 15),
	places = world.between(at(33078, 32333, 15), at(33074, 32333, 15)),
	arrives = at(33043, 32341, 15),
	area = { 33035, 32327, 33053, 32345, 15 }, exit = at(34119, 32009, 15),
	level = 250,
})
