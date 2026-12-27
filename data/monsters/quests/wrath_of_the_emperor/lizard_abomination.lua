monster("Lizard Abomination", {
	health = 95000, experience = 9700, speed = 150,
	outfit = { look = 364 },
	light = { level = 4, color = 113 },

	retarget = { every = 2, chance = 10 },
	events = { "ZalamonDeath" },

	shouts = {
		"NOOOO! NOW YOU HERETICS WILL FACE MY GODLY WRATH!",
		"RAAARRRR! I WILL DEVOL YOU!",
		"I WILL MAKE YOU ZHEE!",
	},

	resists = { physical = 15, energy = -10, earth = 100, fire = -10, ice = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 550 } },
		{ element = "earth", damage = { 0, 980 }, chance = 40, radius = 3, effect = "poison hit" },
		{ element = "life drain", damage = { 200, 300 }, chance = 50, length = 8, spread = 3, effect = "red magic" },
		{ hastens = { by = 0, lasts = 10 }, chance = 20, radius = 3, effect = "poison area" },
	},

	armor = 55, defense = 60,
	defenses = {
		{ heals = { 50, 350 }, chance = 25, effect = "blue magic" },
	},
})
