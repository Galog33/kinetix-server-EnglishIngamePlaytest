monster("Makeshift Home", {
	health = 6900, experience = 1800, speed = 0,
	outfit = { item = 27366 },
	pushes_creatures = false,

	retarget = { every = 5, chance = 10 },
	events = { "MakeshiftHomeDeath" },

	resists = { earth = 100, fire = -40, ice = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 120, 200 } },
		{ element = "physical", damage = { 70, 230 }, chance = 60, range = 3, missile = "arrow" },
	},

	armor = 10, defense = 5,
})
