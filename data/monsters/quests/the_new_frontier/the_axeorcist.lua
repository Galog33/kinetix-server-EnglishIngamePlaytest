monster("The Axeorcist", {
	description = "the Axeorcist",
	health = 5100, experience = 3000, speed = 125,
	outfit = { look = 8 },
	corpse = 5980,

	retarget = { every = 2, chance = 9 },
	avoids = { "fire", "energy", "poison" },

	shouts = { "DEESTRUCTIOON!", "Blood! Carnage! Muhahaha!" },

	resists = { energy = -10, earth = -10, holy = 10, death = -10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 276 } },
		{ element = "physical", damage = { 100, 230 }, every = 3, chance = 34, range = 7, missile = "whirling axe" },
		{ element = "physical", damage = { 100, 200 }, chance = 15, radius = 3, effect = "blocked hit" },
	},

	armor = 15, defense = 15,
	defenses = {
		{ hastens = { by = 0.29, lasts = 6 }, chance = 15, effect = "red magic" },
	},
})
