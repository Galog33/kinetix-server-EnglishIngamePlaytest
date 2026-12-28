-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Killing in the Name of...: the lairs of the bosses. Who was sent there steps
-- through the portal alone, a single time, and has ten minutes to kill and loot
-- what lives in it.
local hunting = include("quests/hunting_tasks")

local TIME = 10 * 60
local MAY_GO, WAS_THERE = 1, 2

-- One of the four leaders of the pirates, another each time.
local PIRATES = { "Brutus Bloodbeard", "Deadeye Devious", "Lethal Lissy", "Ron the Ripper" }
local pirate = PIRATES[math.random(#PIRATES)]
local function a_pirate()
	return pirate
end

-- { boss, where the way in is, where players come back to, where they arrive,
-- where the boss is, the way out and the areas of the lair }. Those that
-- Grizzly Adams does not choose from have a `quest` of their own.
local lairs = {
	{ "The Snapper",
		from = { 32608, 32714, 8 }, back = { 32608, 32713, 8 }, to = { 32610, 32723, 8 }, boss = { 32617, 32732, 8 }, out = { 32610, 32722, 8 },
		areas = { { 32608, 32722, 32618, 32732, 8 } } },
	{ "Hide",
		from = { 32822, 32693, 8 }, back = { 32822, 32694, 8 }, to = { 32815, 32703, 8 }, boss = { 32816, 32712, 8 }, out = { 32815, 32702, 8 },
		areas = { { 32811, 32702, 32822, 32712, 8 } } },
	{ "Deathbine",
		from = { 32722, 32762, 8 }, back = { 32722, 32763, 8 }, to = { 32715, 32736, 8 }, boss = { 32714, 32713, 8 }, out = { 32715, 32737, 8 },
		areas = { { 32707, 32711, 32725, 32737, 8 } } },
	{ "The Bloodtusk",
		from = { 32104, 31116, 2 }, back = { 32104, 31115, 2 }, to = { 32102, 31124, 2 }, boss = { 32102, 31134, 2 }, out = { 32102, 31123, 2 },
		areas = { { 32096, 31123, 32106, 31134, 2 } } },
	{ "Shardhead",
		from = { 32141, 31144, 3 }, back = { 32141, 31145, 3 }, to = { 32152, 31137, 3 }, boss = { 32159, 31132, 3 }, out = { 32150, 31137, 3 },
		areas = { { 32150, 31129, 32160, 31142, 3 } } },
	{ "Esmeralda",
		from = { 32758, 31245, 9 }, back = { 32758, 31244, 9 }, to = { 32759, 31252, 9 }, boss = { 32759, 31258, 9 }, out = { 32759, 31251, 9 },
		areas = { { 32756, 31251, 32763, 31258, 9 } } },
	{ "Fleshcrawler",
		from = { 33044, 32794, 11 }, back = { 33044, 32795, 11 }, to = { 33100, 32785, 11 }, boss = { 33121, 32797, 11 }, out = { 33100, 32786, 11 },
		areas = { { 33097, 32776, 33127, 32802, 11 } } },
	{ "Ribstride",
		from = { 33109, 32803, 13 }, back = { 33109, 32804, 13 }, to = { 33012, 32813, 13 }, boss = { 33013, 32801, 13 }, out = { 33012, 32814, 13 },
		areas = { { 33003, 32796, 33022, 32814, 13 } } },
	{ "The Bloodweb",
		from = { 32122, 31188, 4 }, back = { 32122, 31189, 4 }, to = { 32019, 31037, 8 }, boss = { 32032, 31033, 8 }, out = { 32019, 31039, 8 },
		areas = { { 32011, 31021, 32034, 31042, 8 } } },
	{ "Thul",
		from = { 32085, 32782, 12 }, back = { 32085, 32781, 12 }, to = { 32078, 32780, 13 }, boss = { 32088, 32780, 13 }, out = { 32077, 32780, 13 },
		areas = { { 32077, 32775, 32088, 32787, 13 } } },
	{ "The Old Widow",
		from = { 32814, 32280, 8 }, back = { 32814, 32281, 8 }, to = { 32805, 32280, 8 }, boss = { 32797, 32281, 8 }, out = { 32806, 32280, 8 },
		areas = { { 32796, 32275, 32806, 32287, 8 } } },
	{ "Hemming",
		from = { 32992, 31443, 7 }, back = { 32992, 31444, 7 }, to = { 32999, 31452, 8 }, boss = { 33013, 31441, 8 }, out = { 32999, 31453, 8 },
		areas = { { 32997, 31438, 33014, 31453, 8 } } },
	{ "Tormentor",
		from = { 32072, 31283, 10 }, back = { 32072, 31282, 10 }, to = { 32043, 31258, 11 }, boss = { 32058, 31267, 11 }, out = { 32042, 31258, 11 },
		areas = { { 32040, 31250, 32062, 31277, 11 } } },
	{ "Flameborn",
		from = { 32816, 31026, 7 }, back = { 32816, 31027, 7 }, to = { 32940, 31064, 8 }, boss = { 32947, 31058, 8 }, out = { 32939, 31066, 8 },
		areas = { { 32933, 31050, 32955, 31069, 8 } } },
	{ "Fazzrah",
		from = { 33310, 31183, 7 }, back = { 33310, 31184, 7 }, to = { 32993, 31175, 7 }, boss = { 33005, 31174, 7 }, out = { 32989, 31177, 7 },
		areas = { { 32988, 31171, 33017, 31183, 7 } } },
	{ "Tromphonyte",
		from = { 33136, 31186, 8 }, back = { 33136, 31187, 8 }, to = { 33111, 31184, 8 }, boss = { 33120, 31195, 8 }, out = { 33111, 31183, 8 },
		areas = { { 33102, 31170, 33124, 31206, 8 } } },
	{ "Sulphur Scuttler",
		from = { 33286, 31112, 8 }, back = { 33286, 31113, 8 }, to = { 33269, 31046, 9 }, boss = { 33274, 31037, 9 }, out = { 33269, 31048, 9 },
		areas = { { 33264, 31028, 33286, 31051, 9 } } },
	{ "Bruise Payne",
		from = { 32679, 31114, 3 }, back = { 32679, 31115, 3 }, to = { 33237, 31006, 2 }, boss = { 33266, 31016, 2 }, out = { 33238, 31004, 2 },
		areas = { { 33229, 31004, 33273, 31027, 2 } } },
	{ "The Many",
		from = { 32920, 32883, 8 }, back = { 32920, 32882, 8 }, to = { 32921, 32893, 8 }, boss = { 32926, 32903, 8 }, out = { 32921, 32892, 8 },
		areas = { { 32916, 32892, 32926, 32903, 8 } } },
	{ "The Noxious Spawn",
		from = { 32842, 32660, 11 }, back = { 32842, 32659, 11 }, to = { 32842, 32667, 11 }, boss = { 32843, 32675, 11 }, out = { 32842, 32666, 11 },
		areas = { { 32838, 32666, 32847, 32675, 11 } } },
	{ "Gorgo",
		from = { 32799, 32501, 11 }, back = { 32799, 32502, 11 }, to = { 32759, 32447, 11 }, boss = { 32763, 32435, 11 }, out = { 32759, 32449, 11 },
		areas = { { 32750, 32430, 32767, 32449, 11 } } },
	{ "Stonecracker",
		from = { 33251, 31719, 14 }, back = { 33252, 31719, 14 }, to = { 33259, 31694, 15 }, boss = { 33257, 31705, 15 }, out = { 33259, 31693, 15 },
		areas = { { 33254, 31693, 33265, 31707, 15 } } },
	{ "Leviathan",
		from = { 31926, 31071, 10 }, back = { 31926, 31072, 10 }, to = { 31915, 31071, 10 }, boss = { 31903, 31072, 10 }, out = { 31916, 31071, 10 },
		areas = { { 31901, 31065, 31916, 31079, 10 } } },
	{ "Kerberos",
		from = { 32044, 32547, 14 }, back = { 32044, 32548, 14 }, to = { 32048, 32581, 15 }, boss = { 32032, 32565, 15 }, out = { 32048, 32582, 15 },
		areas = { { 32030, 32556, 32052, 32582, 15 } } },
	{ "Ethershreck",
		from = { 33115, 31004, 8 }, back = { 33115, 31005, 8 }, to = { 33089, 31021, 8 }, boss = { 33085, 31004, 8 }, out = { 33089, 31022, 8 },
		areas = { { 33077, 31001, 33098, 31022, 8 } } },
	{ "Paiz the Pauperizer",
		from = { 33066, 31104, 2 }, back = { 33066, 31105, 2 }, to = { 33069, 31110, 1 }, boss = { 33082, 31105, 1 }, out = { 33068, 31110, 1 },
		areas = { { 33068, 31104, 33083, 31115, 1 } } },
	{ "Bretzecutioner",
		from = { 32003, 31189, 10 }, back = { 32003, 31190, 10 }, to = { 31973, 31184, 10 }, boss = { 31979, 31176, 10 }, out = { 31973, 31186, 10 },
		areas = { { 31958, 31167, 31987, 31186, 10 } } },
	{ "Zanakeph",
		from = { 33095, 31075, 12 }, back = { 33095, 31076, 12 }, to = { 33077, 31040, 12 }, boss = { 33082, 31056, 12 }, out = { 33077, 31039, 12 },
		areas = { { 33064, 31039, 33090, 31060, 12 } } },
	{ "Tiquandas Revenge", quest = "MissionTiquandasRevenge", killed = "TiquandasRevengeCount",
		from = { 32877, 32583, 7 }, back = { 32877, 32584, 7 }, to = { 32888, 32580, 4 }, boss = { 32888, 32586, 4 }, out = { 32888, 32578, 4 },
		areas = { { 32881, 32578, 32892, 32588, 4 } } },
	{ "Demodras", quest = "MissionDemodras", killed = "DemodrasCount",
		from = { 32769, 32290, 10 }, back = { 32769, 32291, 10 }, to = { 32748, 32287, 10 }, boss = { 32747, 32294, 10 }, out = { 32748, 32286, 10 },
		areas = { { 32740, 32286, 32756, 32299, 10 } } },
	{ "Necropharus", quest = "LugriNecromancers",
		from = { 33046, 32439, 11 }, back = { 33046, 32440, 11 }, to = { 33028, 32426, 12 }, boss = { 33026, 32422, 12 }, out = { 33028, 32429, 12 },
		areas = { { 33022, 32417, 33033, 32429, 12 } } },
	{ "The Horned Fox", quest = "BudrikMinos",
		from = { 32450, 31988, 9 }, back = { 32450, 31987, 9 }, to = { 32458, 31994, 9 }, boss = { 32458, 32005, 9 }, out = { 32457, 31992, 9 },
		areas = { { 32455, 31992, 32460, 31997, 9 }, { 32454, 31998, 32464, 32008, 9 } } },
	{ a_pirate, quest = "PirateTask",
		from = { 31978, 32853, 1 }, back = { 31978, 32854, 1 }, to = { 31976, 32896, 0 }, boss = { 31983, 32897, 0 }, out = { 31974, 32896, 0 },
		areas = { { 31974, 32893, 31986, 32902, 0 } } },
	{ "Merikh the Slaughterer", quest = "GreenDjinnTask",
		from = { 32870, 31112, 4 }, back = { 32870, 31113, 4 }, to = { 32876, 31120, 8 }, boss = { 32875, 31112, 8 }, out = { 32878, 31119, 8 },
		areas = { { 32870, 31111, 32881, 31122, 8 } } },
	{ "Fahim the Wise", quest = "BlueDjinnTask",
		from = { 32815, 31119, 3 }, back = { 32815, 31118, 3 }, to = { 32811, 31121, 2 }, boss = { 32811, 31114, 2 }, out = { 32814, 31120, 2 },
		areas = { { 32809, 31114, 32815, 31121, 2 } } },
}

local by_monster = {}
for _, boss in ipairs(hunting.bosses) do
	by_monster[boss.monster] = boss
end

local function at(place)
	return world.position(unpack(place))
end

for _, lair in ipairs(lairs) do
	local boss = by_monster[lair[1]] or {}
	local quest, killed = lair.quest or boss.quest, lair.killed or boss.killed
	assert(quest, "a lair needs a quest")
	world.boss_room({
		boss = lair[1], at = at(lair.boss),
		alone = at(lair.from), arrives = at(lair.to), exit = at(lair.back), portal = at(lair.out),
		areas = lair.areas,
		wait = 0, time = TIME, time_after = 0,
		may = function(player)
			return hunting.get(player, quest) == MAY_GO, "You may not enter this lair."
		end,
		began = function(_, _, team)
			for _, player in ipairs(team) do
				hunting.set(player, quest, WAS_THERE)
				player:message("You have ten minutes to kill and loot this boss. Otherwise you will lose that chance and will be kicked out.")
			end
		end,
		fell = function(_, players)
			for _, player in ipairs(players) do
				if killed and hunting.get(player, quest) == WAS_THERE then
					hunting.set(player, killed, 1)
				end
			end
		end,
		ended = function()
			if lair[1] == a_pirate then
				pirate = PIRATES[math.random(#PIRATES)]
			end
		end,
	})
end
