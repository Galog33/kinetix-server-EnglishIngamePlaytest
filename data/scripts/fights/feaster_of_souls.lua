-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The rooms of Feaster of Souls that a lever opens. Brain Head has a file of
-- its own.
local at = world.position
local MINUTE = 60

world.boss_room({
	boss = "The Dread Maiden", at = at(33712, 31503, 14),
	lever = at(33738, 31506, 14),
	places = world.between(at(33739, 31506, 14), at(33743, 31506, 14)),
	arrives = at(33712, 31509, 14),
	area = { 33703, 31494, 33721, 31512, 14 }, exit = at(33557, 31524, 10),
	level = 250,
})

world.boss_room({
	boss = "The Fear Feaster", at = at(33711, 31469, 14),
	lever = at(33733, 31471, 14),
	places = world.between(at(33734, 31471, 14), at(33738, 31471, 14)),
	arrives = at(33711, 31474, 14),
	area = { 33705, 31463, 33719, 31477, 14 }, exit = at(33609, 31495, 10),
	level = 250,
})

world.boss_room({
	boss = "The Pale Worm", at = at(33805, 31504, 14),
	lever = at(33771, 31504, 14),
	places = {
		at(33772, 31504, 14), at(33773, 31504, 14), at(33774, 31504, 14), at(33775, 31504, 14),
		at(33773, 31503, 14), at(33774, 31503, 14), at(33775, 31503, 14), at(33773, 31505, 14),
		at(33774, 31505, 14), at(33775, 31505, 14),
	},
	arrives = at(33808, 31513, 14),
	area = { 33793, 31496, 33816, 31515, 14 }, exit = at(33572, 31451, 10),
	level = 250, time = 25 * MINUTE,
})

world.boss_room({
	boss = "The Unwelcome", at = at(33708, 31539, 14),
	lever = at(33735, 31537, 14),
	places = world.between(at(33736, 31537, 14), at(33740, 31537, 14)),
	arrives = at(33707, 31545, 14),
	area = { 33699, 31529, 33719, 31546, 14 }, exit = at(33611, 31528, 10),
	level = 250,
})
