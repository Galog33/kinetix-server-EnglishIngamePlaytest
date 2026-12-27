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
		{ "cyan crystal fragment", chance = 55 },
		{ "poison gland", chance = 54.5 },
		{ "great mana potion", chance = 80 },
		{ "plate armor", chance = 64 },
		{ "green gem", chance = 35 },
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
