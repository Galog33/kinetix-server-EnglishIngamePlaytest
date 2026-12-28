-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The three difficulties of the barbarian arena, for its pits and for Halvar.
local arena = {}

arena.QUEST = "U8_0.BarbarianArena."

-- `quest` ends the names of what is kept: its log, its door and its trophy.
arena.levels = {
	{
		quest = "Greenhorn", fee = 1000, achievement = "Greenhorn", welcome = "Welcome back, little hero!",
		fireworks = "blue fireworks", trophy = 5807, stands = world.position(32229, 31065, 7),
		fighters = {
			"Frostfur", "Bloodpaw", "Bovinus", "Achad", "Colerian the Barbarian", "The Hairy One",
			"Axeitus Headbanger", "Rocky", "Cursed Gladiator", "Orcus the Cruel",
		},
	},
	{
		quest = "Scrapper", fee = 5000, achievement = "Scrapper", welcome = "Congratulations, brave warrior!",
		fireworks = "yellow fireworks", trophy = 5806, stands = world.position(32229, 31058, 7),
		fighters = {
			"Avalanche", "Kreebosh the Exile", "The Dark Dancer", "The Hag", "Slim", "Grimgor Guteater",
			"Drasilla", "Spirit of Earth", "Spirit of Water", "Spirit of Fire",
		},
	},
	{
		quest = "Warlord", fee = 10000, achievement = "Warlord of Svargrond",
		welcome = "Respect and honour to you, champion!",
		fireworks = "red fireworks", trophy = 5805, stands = world.position(32229, 31051, 7),
		fighters = {
			"Webster", "Darakan the Executioner", "Norgle Glacierbeard", "The Pit Lord", "Svoren the Mad",
			"The Masked Marauder", "Gnorre Chyllson", "Fallen Mooh'Tah Master Ghar", "Deathbringer",
			"The Obliverator",
		},
	},
}

-- Which one a player fights for now; nothing after winning all three.
function arena.level_of(player)
	return arena.levels[math.max(player:quest(arena.QUEST .. "Arena"), 1)]
end

return arena
