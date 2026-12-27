monster("Rocky", {
	description = "Rocky",
	health = 390, experience = 190, speed = 85,
	outfit = { look = 95 },
	race = "undead",
	corpse = 7349,
	pushes_creatures = false,

	retarget = false,
	steady = 95,
	avoids = { "fire" },

	says = {
		"Another little gladiator!",
		"Come into my embrace.",
		"You are too soft for a fight.",
		"You'll be history soon enough.",
	},

	resists = { energy = 100, earth = 100, fire = -1 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 80 } },
	},

	armor = 30, defense = 30,
	defenses = {
		{ heals = { 15, 35 }, chance = 50, effect = "blue magic" },
	},
})
