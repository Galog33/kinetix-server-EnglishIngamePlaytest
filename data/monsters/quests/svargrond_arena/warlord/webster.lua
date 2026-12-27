monster("Webster", {
	description = "Webster",
	health = 2950, experience = 1200, speed = 145,
	outfit = { look = 263 },
	race = "undead",
	corpse = 7349,
	pushes_creatures = false,

	retarget = false,
	steady = 95,
	avoids = { "energy" },

	says = { "You are lost.", "Come my little morsel.", "So tasty!", "I'll get you!" },

	resists = { energy = -1, ice = 100 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 } },
		{ slows = { by = 0.5, lasts = 0.04 }, every = 3.5, chance = 65, range = 1, radius = 1, effect = "red magic", aim = "target" },
		{ element = "energy", damage = { 13, 80 }, every = 3, chance = 75, range = 7, missile = "energy" },
	},

	armor = 29, defense = 34,
	defenses = {
		{ hastens = { by = 0.5, lasts = 2.5 }, every = 5, effect = "red magic" },
	},
})
