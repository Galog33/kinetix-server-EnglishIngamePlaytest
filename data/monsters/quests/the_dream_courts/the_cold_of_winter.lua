monster("The Cold of Winter", {
	health = 40, experience = 0, speed = 95,
	outfit = { look = 53 },
	corpse = 5998,
	pushes_creatures = false,

	retarget = false,
	flees_below = 10,

	resists = { ice = 100 },
	absorbs = { ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 2 } },
	},

	armor = 15, defense = 15,
})
