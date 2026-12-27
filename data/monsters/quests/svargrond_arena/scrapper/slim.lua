monster("Slim", {
	description = "Slim",
	health = 1025, experience = 580, speed = 100,
	outfit = { look = 101 },
	race = "undead",
	corpse = 7349,
	pushes_creatures = false,

	retarget = false,
	steady = 95,
	avoids = { "fire", "energy" },

	says = { "Zhroozzzzs.", "Knooorrrrr!", "Cccchhhhhhhhh!" },

	resists = { earth = 100, fire = -10, holy = -1, death = 100 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 150 } },
		{ leaves = "poison field", every = 1, chance = 50, missile = "poison" },
		{ element = "physical", damage = { 10, 50 }, every = 3.049, chance = 40, effect = "hit area" },
	},

	armor = 36, defense = 38,
})
