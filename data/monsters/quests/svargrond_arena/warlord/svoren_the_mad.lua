monster("Svoren the Mad", {
	description = "Svoren the Mad",
	health = 6310, experience = 3000, speed = 90,
	outfit = { look = 254, head = 80, body = 61, legs = 43, feet = 5 },
	corpse = 7349,
	pushes_creatures = false,

	retarget = false,
	steady = 95,

	says = {
		"No mommy NO, Leave me alone!",
		"Not that tower again!",
		"The cat has grown some horns!",
		"What was I doing here again?",
		"Are we there soon mommy?",
		"Ah madness I embrace you!",
	},

	resists = { energy = 100, earth = 100, fire = 100, ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 525 } },
		{ slows = { by = 0.25, lasts = 0.04 }, every = 3.5, chance = 35, range = 1, radius = 1, effect = "red magic", aim = "target" },
	},

	armor = 25, defense = 27,
})
