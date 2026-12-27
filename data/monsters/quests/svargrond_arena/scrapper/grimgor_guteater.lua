monster("Grimgor Guteater", {
	description = "Grimgor Guteater",
	health = 1155, experience = 670, speed = 120,
	outfit = { look = 2 },
	corpse = 7349,
	pushes_creatures = false,

	retarget = false,
	steady = 95,
	avoids = { "energy", "poison" },

	says = { "Don't run, You're burning off precious fat." },

	resists = { energy = 20, earth = -10, fire = 100, death = -1 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 230 } },
		{ element = "physical", damage = { 55, 130 }, every = 4, chance = 60, missile = "throwing star" },
	},

	armor = 45, defense = 45,
})
