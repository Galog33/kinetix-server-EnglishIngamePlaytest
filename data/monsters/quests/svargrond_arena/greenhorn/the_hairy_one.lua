monster("The Hairy One", {
	description = "The Hairy One",
	health = 325, experience = 115, speed = 120,
	outfit = { look = 116 },
	corpse = 7349,
	pushes_creatures = false,

	retarget = false,
	steady = 95,
	avoids = { "fire", "energy", "poison" },

	says = { "Hugah!", "Ungh! Ungh!" },

	resists = { energy = 5, fire = -20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 70 } },
	},

	armor = 16,
})
