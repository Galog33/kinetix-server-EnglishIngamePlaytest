monster("Shaburak Lord", {
	health = 2100, experience = 1200, speed = 120,
	outfit = { look = 409 },
	race = "fire",
	corpse = 12823,
	prey = false,

	bestiary = {
		number = 725, class = "demon", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Demonwar Crypt",
	},

	steady = 80,
	avoids = { "poison" },

	shouts = {
		"GREEN IS MEAN!",
		"WE RULE!",
		"POWER TO THE SHABURAK!",
		"DEATH TO THE ASKARAK!",
		"ONLY WE ARE TRUE DEMONS!",
	},

	loot = {
		{ "small ruby", chance = 6.12, count = 5 },
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 78 },
		{ "platinum coin", chance = 33.333, count = 2 },
		{ 3051, chance = 1.652 }, -- energy ring
		{ "wand of inferno", chance = 0.8 },
		{ "steel boots", chance = 0.16 },
		{ "brown mushroom", chance = 5.346 },
		{ "magic sulphur", chance = 0.62 },
		{ "bullseye potion", chance = 0.4 },
		{ "strong health potion", chance = 7 },
		{ "strong mana potion", chance = 7 },
		{ "magma coat", chance = 0.1 },
	},

	resists = { energy = 65, earth = -20, fire = 100, ice = 65, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 251 } },
		{ element = "fire", damage = { 30, 75 }, chance = 20, range = 7, radius = 6, effect = "fire attack", missile = "fire" },
		{ "shaburak wave", damage = { 80, 170 }, chance = 15 },
		{ element = "fire", damage = { 140, 200 }, chance = 10, length = 4, effect = "fire attack" },
		{ slows = { by = 0.65, lasts = 15 }, chance = 10, radius = 1, effect = "red magic", aim = "target" },
	},

	armor = 40, defense = 20, mitigation = 1.18,
	defenses = {
		{ heals = { 100, 150 }, chance = 5, effect = "blue magic" },
	},
})
