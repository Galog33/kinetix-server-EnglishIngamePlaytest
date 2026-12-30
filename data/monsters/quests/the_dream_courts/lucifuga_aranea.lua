monster("Lucifuga Aranea", {
	health = 12000, experience = 10000, speed = 110,
	outfit = { look = 263 },
	race = "undead",
	corpse = 7344,
	light = { level = 5, color = 107 },
	pushes_creatures = false,

	retarget = { every = 4, chance = 15 },
	steady = 80,
	avoids = { "fire" },

	loot = {
		{ "platinum coin" },
		{ "great mana potion", chance = 80 },
		{ "plate armor", chance = 64 },
		{ "cyan crystal fragment", chance = 55 },
		{ "poison gland", chance = 54.5 },
		{ "green gem", chance = 35 },
		{ "gold ingot", chance = 9 }, -- ASSUMED(15.40): the chance
		{ "blue crystal shard", chance = 5.7 }, -- ASSUMED(15.40): the chance
		{ 281, chance = 5.3 }, -- giant shimmering pearl. ASSUMED(15.40): the chance
		{ 7441, chance = 5.1 }, -- ice cube. ASSUMED(15.40): the chance
		{ "guardian halberd", chance = 5 }, -- ASSUMED(15.40): the chance
		{ "crystal sword", chance = 4.7 }, -- ASSUMED(15.40): the chance
		{ "halberd", chance = 3 }, -- ASSUMED(15.40): the chance
		{ "obsidian lance", chance = 1.5 }, -- ASSUMED(15.40): the chance
		{ "crystal necklace", chance = 1.5 }, -- ASSUMED(15.40): the chance
		{ 3053, chance = 1.5 }, -- time ring. ASSUMED(15.40): the chance
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 }, over_time = { condition = "poison", total = 160, every = 4 } },
		{ slows = { by = 0.8, lasts = 15 }, chance = 15, range = 7, radius = 6, effect = "poff" },
		{ element = "ice", damage = { 50, 100 }, chance = 15, range = 7, effect = "ice area", missile = "ice" },
		{ slows = { by = 0.6, lasts = 10 }, chance = 20, range = 7, missile = "snowball" },
	},

	armor = 40, defense = 40,
	defenses = {
		{ hastens = { by = 0.25, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
