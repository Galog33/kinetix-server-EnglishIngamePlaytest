-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The bosses of Forgotten Knowledge.
local at = world.position
local MINUTE, DAY = 60, 86400

-- The knight comes on its mount, among six trees, and fights on foot at the end.
local function with_trees()
	local monsters = { { "Mounted Thorn Knight", at = at(32624, 32880, 14) } }
	for _ = 1, 6 do
		table.insert(monsters, { "Possessed Tree", at = at(math.random(32619, 32629), math.random(32877, 32884), 14) })
	end
	return monsters
end

world.boss_room({
	boss = "Soul of Dragonking Zyrtarch", at = at(33359, 31182, 12),
	lever = at(33391, 31177, 10),
	places = world.between(at(33391, 31178, 10), at(33391, 31182, 10)),
	arrives = at(33359, 31186, 10),
	area = { 33348, 31172, 33368, 31190, 10, 12 }, exit = at(33407, 31172, 10),
	level = 250,
	monsters = {
		{ "Soulcatcher", at = { at(33352, 31187, 10), at(33363, 31187, 10), at(33353, 31176, 10), at(33363, 31176, 10) } },
		{ "Dragonking Zyrtarch", at = at(33357, 31182, 10) },
	},
})

world.boss_room({
	boss = "Lady Tenebris", at = at(32912, 31599, 14),
	lever = at(32902, 31622, 14),
	places = world.between(at(32902, 31623, 14), at(32902, 31627, 14)),
	arrives = at(32911, 31603, 14),
	area = { 32899, 31587, 32923, 31612, 14 }, exit = at(32902, 31629, 14),
	level = 250,
	monsters = {
		{ "Shadow Tentacle", at = { at(32910, 31599, 14), at(32912, 31597, 14), at(32914, 31599, 14) } },
	},
})

world.boss_room({
	boss = "Lloyd", at = at(32799, 32827, 14),
	lever = at(32759, 32867, 14),
	places = world.between(at(32759, 32868, 14), at(32759, 32872, 14)),
	arrives = at(32800, 32831, 14),
	area = { 32785, 32813, 32812, 32838, 14 }, exit = at(32815, 32873, 13),
	level = 250,
	monsters = {
		{ "Cosmic Energy Prism A Invu", at = at(32801, 32827, 14) },
		{ "Cosmic Energy Prism B Invu", at = at(32798, 32827, 14) },
		{ "Cosmic Energy Prism C Invu", at = at(32803, 32826, 14) },
		{ "Cosmic Energy Prism D Invu", at = at(32796, 32826, 14) },
	},
})

world.boss_room({
	boss = "The Last Lore Keeper", at = at(31987, 32839, 14),
	lever = at(32019, 32843, 14),
	places = world.between(at(32018, 32844, 14), at(32020, 32848, 14)),
	arrives = at(31984, 32851, 14),
	area = { 31968, 32821, 32004, 32865, 14, 15 }, exit = at(32035, 32859, 14),
	level = 250, wait = 14 * DAY, time = 17 * MINUTE,
	monsters = {
		{ "Bound Astral Power", at = {
			at(31973, 32840, 15), at(31973, 32856, 15), at(31989, 32856, 15), at(31989, 32840, 15),
		} },
		{ "A Shielded Astral Glyph", at = at(31986, 32840, 14) },
		{ "The Distorted Astral Source", at = at(31986, 32823, 15) },
		{ "An Astral Glyph", at = at(31989, 32823, 15) },
	},
})

world.boss_room({
	boss = "The Enraged Thorn Knight",
	monsters = with_trees,
	lever = at(32657, 32876, 14),
	places = world.between(at(32657, 32877, 14), at(32657, 32881, 14)),
	arrives = at(32624, 32886, 14),
	area = { 32613, 32869, 32636, 32892, 14 }, exit = at(32678, 32888, 14),
	level = 250,
})

world.boss_room({
	boss = "The Time Guardian", at = at(32977, 31662, 14),
	lever = at(33010, 31659, 14),
	places = world.between(at(33010, 31660, 14), at(33010, 31664, 14)),
	arrives = at(32977, 31667, 14),
	area = { 32967, 31654, 32989, 31677, 14 }, exit = at(32870, 32724, 14),
	level = 250,
	monsters = {
		{ "The Freezing Time Guardian", at = at(32975, 31664, 13) },
		{ "The Blazing Time Guardian", at = at(32980, 31664, 13) },
	},
})

-- The melting horror waits in the north until the egg of the dragon weakens the
-- solid one, and then takes its place for a while.
world.boss_room({
	boss = "Melting Frozen Horror", at = at(32267, 31071, 14),
	lever = at(32302, 31087, 14),
	places = world.between(at(32302, 31088, 14), at(32302, 31092, 14)),
	arrives = at(32271, 31097, 14),
	area = { 32264, 31070, 32284, 31104, 14 }, exit = at(32319, 31091, 14),
	time = 30 * MINUTE,
	monsters = {
		{ "Solid Frozen Horror", at = at(32269, 31091, 14) },
		{ "Icicle", at = { at(32266, 31084, 14), at(32272, 31084, 14) } },
		{ "Dragon Egg", at = at(32269, 31084, 14) },
	},
})
