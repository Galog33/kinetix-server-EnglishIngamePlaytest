monster("The Pit Lord", {
	description = "The Pit Lord",
	health = 5270, experience = 2500, speed = 135,
	outfit = { look = 55 },
	corpse = 7349,
	pushes_creatures = false,

	retarget = false,
	steady = 95,
	avoids = { "fire", "energy", "poison" },

	says = { "I won't let you escape!", "I'll crush you beneath my feet!" },
	shouts = { "I'LL GET YOU ALL!" },

	resists = { earth = 1, ice = -1 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 380 } },
		{ element = "physical", damage = { 100, 250 }, every = 7.5, missile = "large rock" },
	},

	armor = 46, defense = 44,
	defenses = {
		{ hastens = { by = 0.5, lasts = 2.5 }, every = 5, effect = "red magic" },
		{ heals = { 20, 50 }, every = 6, chance = 65, effect = "blue magic" },
	},
})
