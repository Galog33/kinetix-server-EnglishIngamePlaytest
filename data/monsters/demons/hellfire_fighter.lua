monster("Hellfire Fighter", {
	health = 3800, experience = 3800, speed = 165,
	outfit = { look = 243 },
	race = "fire",
	corpse = 6323,
	light = { level = 5, color = 212 },

	bestiary = {
		number = 295, class = "demon", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Pits of Inferno, Demon Forge, Fury Dungeon.",
	},

	prefers = { nearest = 80, random = 20 },
	avoids = { "energy", "poison" },

	loot = {
		{ "emerald bangle", chance = 2.2 },
		{ 3019, chance = 0.19 }, -- demonbone amulet
		{ "small diamond", chance = 1.4 },
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 40, count = 100 },
		{ "gold coin", chance = 10, count = 46 },
		{ "wand of inferno", chance = 9.45 },
		{ "burnt scroll", chance = 50 },
		{ "blank rune", chance = 30, count = 2 },
		{ "fire sword", chance = 4.14 },
		{ "fire axe", chance = 0.44 },
		{ "soul orb", chance = 12.15 },
		{ "demonic essence", chance = 14.5 },
		{ "magma legs", chance = 0.682 },
		{ "magma coat", chance = 0.38 },
		{ "fiery heart", chance = 9.57 },
		{ "piece of hellfire armor", chance = 5.06 },
		{ 12600, chance = 0.67 }, -- coal
		{ "eternal flames", chance = 0.38 },
	},

	resists = { physical = 50, energy = 20, fire = 100, ice = -25, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 520 } },
		{ leaves = "fire field", chance = 10, range = 7, radius = 3, missile = "fire" },
		{ element = "fire", damage = { 392, 1500 }, chance = 10, length = 8, effect = "fire attack" },
		{ element = "fire", damage = { 60, 330 }, chance = 15, range = 7, radius = 3, effect = "burning" },
		{ "hellfire fighter soulfire", chance = 15 },
	},

	armor = 62, defense = 35, mitigation = 1.6,
})
