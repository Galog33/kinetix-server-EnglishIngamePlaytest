monster("The Keeper", {
	description = "The Keeper",
	health = 40000, experience = 3205, speed = 145,
	outfit = { look = 220 },
	race = "venom",
	corpse = 11360,
	reward_boss = true,

	flees_below = 275, steady = 80,
	avoids = { "fire" },
	events = { "TheKeeperDeath" },

	resists = { energy = -10, earth = 100, fire = -10, ice = 20, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 } },
		{ slows = { by = 0.35, lasts = 12 }, every = 4, chance = 20, range = 7, missile = "poison" },
		{ element = "earth", damage = { 80, 300 }, chance = 20, range = 7, missile = "poison" },
		{ element = "life drain", damage = { 200, 500 }, chance = 10, length = 8, spread = 3, effect = "red sound" },
		{ becomes = { item = 3976, lasts = 3 }, chance = 1, range = 7, effect = "blue magic" },
		{ element = "earth", damage = { 200, 500 }, chance = 10, length = 8, spread = 3, effect = "poison area" },
	},

	armor = 35, defense = 35,
	defenses = {
		{ heals = { 250, 400 }, chance = 15, effect = "blue magic" },
	},
})
