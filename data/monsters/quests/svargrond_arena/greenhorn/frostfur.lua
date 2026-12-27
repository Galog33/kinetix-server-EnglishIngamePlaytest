monster("Frostfur", {
	description = "Frostfur",
	health = 65, experience = 35, speed = 85,
	outfit = { look = 52 },
	corpse = 7349,
	pushes_creatures = false,

	retarget = false,
	steady = 95,
	avoids = { "fire", "energy", "poison" },

	says = { "Grrr" },

	resists = { energy = -10, earth = 20, fire = 20 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 30 } },
	},

	armor = 5, defense = 3,
})
