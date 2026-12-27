monster("Bovinus", {
	description = "Bovinus",
	health = 150, experience = 60, speed = 85,
	outfit = { look = 25 },
	corpse = 7349,
	pushes_creatures = false,

	retarget = false,
	steady = 95,
	avoids = { "fire", "energy", "poison" },

	resists = { energy = 5, earth = 20, fire = 20 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 50 } },
	},

	armor = 10, defense = 11,
})
