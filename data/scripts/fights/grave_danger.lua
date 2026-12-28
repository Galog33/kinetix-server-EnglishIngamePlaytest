-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The bosses of Grave Danger.
local at = world.position

world.boss_room({
	boss = "Sir Nictros", at = at(33427, 31428, 13),
	ends_with = "Sir Baeloc",
	monsters = { { "Sir Baeloc", at = at(33422, 31428, 13) } },
	lever = at(33423, 31413, 13),
	places = world.between(at(33424, 31413, 13), at(33428, 31413, 13)),
	arrives = at(33423, 31448, 13),
	area = { 33414, 31426, 33433, 31449, 13 }, exit = at(33290, 32474, 9),
	level = 250,
})

world.boss_room({
	boss = "Count Vlarkorth", at = at(33456, 31434, 13),
	lever = at(33454, 31413, 13),
	places = world.between(at(33455, 31413, 13), at(33459, 31413, 13)),
	arrives = at(33454, 31445, 13),
	area = { 33448, 31428, 33464, 31446, 13 }, exit = at(33195, 31690, 8),
	level = 250,
})

world.boss_room({
	boss = "Duke Krule", at = at(33456, 31473, 13),
	lever = at(33454, 31493, 13),
	places = world.between(at(33455, 31493, 13), at(33459, 31493, 13)),
	arrives = at(33455, 31464, 13),
	area = { 33447, 31464, 33464, 31481, 13 }, exit = at(32347, 32167, 12),
	level = 250,
})

world.boss_room({
	boss = "Earl Osam", at = at(33488, 31441, 13),
	lever = at(33515, 31444, 13),
	places = world.between(at(33516, 31444, 13), at(33520, 31444, 13)),
	arrives = at(33488, 31430, 13),
	area = { 33479, 31429, 33497, 31446, 13 }, exit = at(33261, 31986, 8),
	level = 250,
})

world.boss_room({
	boss = "King Zelos", at = at(33443, 31545, 13),
	lever = at(33484, 31546, 13),
	places = world.between(at(33485, 31544, 13), at(33486, 31548, 13)),
	arrives = at(33443, 31554, 13),
	area = { 33433, 31535, 33453, 31555, 13 }, exit = at(32172, 31918, 8),
	level = 250,
})

world.boss_room({
	boss = "Lord Azaram", at = at(33424, 31473, 13),
	lever = at(33421, 31493, 13),
	places = world.between(at(33422, 31493, 13), at(33426, 31493, 13)),
	arrives = at(33423, 31465, 13),
	area = { 33416, 31463, 33432, 31481, 13 }, exit = at(32192, 31819, 8),
	level = 250,
})

world.boss_room({
	boss = "Scarlett Etzel", at = at(33396, 32643, 6),
	lever = at(33395, 32660, 6),
	places = { at(33395, 32661, 6), at(33394, 32662, 6), at(33396, 32662, 6), at(33395, 32662, 6), at(33395, 32663, 6) },
	arrives = at(33396, 32651, 6),
	area = { 33385, 32638, 33406, 32660, 6 }, exit = at(33395, 32665, 6),
})
