monster("Bloodpaw", {
	description = "Bloodpaw",
	health = 100, experience = 50, speed = 78,
	outfit = { look = 42 },
	corpse = 7349,
	pushes_creatures = false,

	retarget = false,
	steady = 95,
	avoids = { "fire", "energy", "poison" },

	resists = { energy = -10, earth = 20, fire = 20 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 40 } },
	},

	armor = 8, defense = 8,
})
