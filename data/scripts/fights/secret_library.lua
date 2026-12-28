-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The bosses of The Secret Library.
local at = world.position

world.boss_room({
	boss = "Ghulosh", at = at(32756, 32720, 10),
	lever = at(32746, 32773, 10),
	places = world.between(at(32747, 32773, 10), at(32751, 32773, 10)),
	arrives = at(32757, 32727, 10),
	area = { 32748, 32713, 32763, 32729, 10 }, exit = at(32660, 32713, 13),
	level = 250,
	monsters = {
		{ "The Book of Death", at = at(32756, 32718, 10) },
	},
})

world.boss_room({
	boss = "Gorzindel", at = at(32687, 32715, 10),
	lever = at(32746, 32749, 10),
	places = world.between(at(32747, 32749, 10), at(32751, 32749, 10)),
	arrives = at(32686, 32721, 10),
	area = { 32680, 32711, 32695, 32726, 10 }, exit = at(32660, 32734, 12),
	level = 250,
	monsters = {
		{ "Mean Minion", at = at(32687, 32717, 10) },
		{ "Malicious Minion", at = {
			at(32687, 32720, 10), at(32687, 32708, 10), at(32698, 32716, 10), at(32693, 32730, 10),
			at(32681, 32730, 10), at(32676, 32716, 10),
		} },
		{ "Stolen Knowledge of Armor", at = at(32687, 32707, 10) },
		{ "Stolen Knowledge of Summoning", at = at(32698, 32715, 10) },
		{ "Stolen Knowledge of Lifesteal", at = at(32693, 32729, 10) },
		{ "Stolen Knowledge of Spells", at = at(32681, 32729, 10) },
		{ "Stolen Knowledge of Healing", at = at(32676, 32715, 10) },
		{ "Stolen Tome of Portals", at = at(32688, 32715, 10) },
	},
})

world.boss_room({
	boss = "Lokathmor", at = at(32751, 32689, 10),
	lever = at(32720, 32749, 10),
	places = world.between(at(32721, 32749, 10), at(32725, 32749, 10)),
	arrives = at(32751, 32685, 10),
	area = { 32742, 32681, 32758, 32696, 10 }, exit = at(32466, 32654, 12),
	level = 250,
	monsters = {
		{ "Knowledge Raider", at = {
			at(32747, 32684, 10), at(32755, 32684, 10), at(32755, 32694, 10), at(32747, 32694, 10),
		} },
	},
})

world.boss_room({
	boss = "Mazzinor", at = at(32725, 32719, 10),
	lever = at(32720, 32773, 10),
	places = world.between(at(32721, 32773, 10), at(32725, 32773, 10)),
	arrives = at(32726, 32726, 10),
	area = { 32716, 32713, 32732, 32728, 10 }, exit = at(32616, 32531, 13),
	level = 250,
	monsters = {
		{ "Wild Knowledge", at = {
			at(32719, 32718, 10), at(32723, 32719, 10), at(32728, 32718, 10), at(32724, 32724, 10),
		} },
	},
})

world.boss_room({
	boss = "The Scourge of Oblivion", at = at(32726, 32727, 11),
	lever = at(32675, 32743, 11),
	places = world.between(at(32676, 32741, 11), at(32677, 32745, 11)),
	arrives = at(32726, 32733, 11),
	area = { 32712, 32723, 32738, 32748, 11 }, exit = at(32480, 32599, 15),
	level = 250,
})

world.boss_room({
	boss = "Brokul", at = at(33483, 31437, 15),
	action_id = 34000, places = world.between(at(33520, 31465, 15), at(33524, 31465, 15)), arrives = at(33484, 31446, 15),
	area = { 33472, 31427, 33496, 31450, 15 }, exit = at(33528, 31464, 14),
	least = 5,
	may = function(player)
		return player:quest("U11_80.TheSecretLibrary.LiquidDeath.Questline") >= 6, "You have not come far enough in the Liquid Death mission."
	end,
})

world.boss_room({
	boss = "Grand Master Oberon", at = at(33365, 31318, 9),
	action_id = 57605, places = world.between(at(33362, 31344, 9), at(33366, 31344, 9)), arrives = at(33364, 31322, 9),
	area = { 33356, 31311, 33376, 31328, 9 }, exit = at(33297, 31285, 9),
})
