-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The bosses of the Ferumbras' Ascension.
local at = world.position
local MINUTE, DAY = 60, 86400

world.boss_room({
	boss = "Ascending Ferumbras", at = at(33392, 31473, 14),
	lever = at(33270, 31476, 14),
	places = world.between(at(33269, 31477, 14), at(33271, 31481, 14)),
	arrives = at(33392, 31479, 14),
	area = { 33379, 31460, 33405, 31485, 14 }, exit = at(33319, 32318, 13),
	wait = 20 * DAY,
	monsters = {
		{ "Rift Invader", at = {
			at(33385, 31466, 14), at(33396, 31466, 14), at(33392, 31480, 14), at(33392, 31468, 14),
			at(33385, 31473, 14), at(33398, 31478, 14), at(33384, 31478, 14), at(33390, 31463, 14),
			at(33400, 31473, 14), at(33400, 31465, 14),
		} },
	},
})

world.boss_room({
	boss = "Mazoran", at = at(33584, 32689, 14),
	lever = at(33593, 32643, 14),
	places = world.between(at(33593, 32644, 14), at(33593, 32648, 14)),
	arrives = at(33585, 32693, 14),
	area = { 33570, 32677, 33597, 32700, 14 }, exit = at(33319, 32318, 13),
	time = 30 * MINUTE,
})

world.boss_room({
	boss = "Plagirath", at = at(33172, 31501, 13),
	lever = at(33229, 31499, 13),
	places = world.between(at(33229, 31500, 13), at(33229, 31504, 13)),
	arrives = at(33173, 31504, 13),
	area = { 33159, 31488, 33190, 31515, 13 }, exit = at(33319, 32318, 13),
	time = 30 * MINUTE,
})

world.boss_room({
	boss = "Ragiaz", at = at(33481, 32334, 13),
	lever = at(33455, 32356, 13),
	places = world.between(at(33456, 32356, 13), at(33460, 32356, 13)),
	arrives = at(33482, 32339, 13),
	area = { 33468, 32319, 33495, 32347, 13 }, exit = at(33319, 32318, 13),
	time = 30 * MINUTE,
	monsters = {
		{ "Death Dragon", at = { at(33476, 32331, 13), at(33476, 32340, 13), at(33487, 32340, 13), at(33488, 32331, 13) } },
	},
})

world.boss_room({
	boss = "The Lord of the Lice", at = at(33220, 31460, 12),
	lever = at(33202, 31475, 11),
	places = world.between(at(33201, 31475, 11), at(33197, 31475, 11)),
	arrives = at(33215, 31470, 12),
	area = { 33187, 31429, 33242, 31487, 12 }, exit = at(33319, 32318, 13),
	wait = 2 * DAY,
})

world.boss_room({
	boss = "Razzagorn", at = at(33422, 32467, 14),
	lever = at(33385, 32455, 14),
	places = world.between(at(33386, 32455, 14), at(33390, 32455, 14)),
	arrives = at(33419, 32467, 14),
	area = { 33407, 32453, 33439, 32481, 14 }, exit = at(33319, 32318, 13),
	time = 30 * MINUTE,
})

world.boss_room({
	boss = "Shulgrax", at = at(33485, 32786, 13),
	lever = at(33434, 32784, 13),
	places = world.between(at(33434, 32785, 13), at(33434, 32789, 13)),
	arrives = at(33485, 32790, 13),
	area = { 33474, 32775, 33496, 32798, 13 }, exit = at(33319, 32318, 13),
	time = 30 * MINUTE,
})

world.boss_room({
	boss = "Tarbaz", at = at(33459, 32844, 11),
	lever = at(33418, 32848, 11),
	places = world.between(at(33418, 32849, 11), at(33418, 32853, 11)),
	arrives = at(33459, 32848, 11),
	area = { 33447, 32832, 33473, 32856, 11 }, exit = at(33319, 32318, 13),
	time = 30 * MINUTE,
})

world.boss_room({
	boss = "The Shatterer", at = at(33406, 32418, 14),
	lever = at(33402, 32465, 13),
	places = world.between(at(33403, 32465, 13), at(33407, 32465, 13)),
	arrives = at(33398, 32414, 14),
	area = { 33377, 32390, 33446, 32447, 14 }, exit = at(33319, 32318, 13),
	wait = 2 * DAY,
})

world.boss_room({
	boss = "Zamulosh", at = at(33643, 32756, 11),
	lever = at(33680, 32740, 11),
	places = world.between(at(33680, 32741, 11), at(33680, 32745, 11)),
	arrives = at(33644, 32760, 11),
	area = { 33632, 32747, 33654, 32765, 11 }, exit = at(33319, 32318, 13),
	time = 30 * MINUTE,
})
