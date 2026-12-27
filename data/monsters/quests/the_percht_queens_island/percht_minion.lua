monster("Percht Minion", {
	health = 55, experience = 0, speed = 80,
	outfit = { look = 53 },
	corpse = 5998,
	pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 10,
	avoids = { "energy", "poison" },

	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 20 } },
	},

	armor = 15, defense = 15,
})
