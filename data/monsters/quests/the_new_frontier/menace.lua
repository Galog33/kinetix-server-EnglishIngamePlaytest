monster("Menace", {
	description = "Menace",
	health = 6000, experience = 3250, speed = 110,
	outfit = { look = 113 },
	corpse = 4239,
	pushes_creatures = false,

	retarget = { every = 2, chance = 9 },

	resists = { earth = 100, fire = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 33, attack = 100 },
	},

	armor = 16, defense = 19,
})
