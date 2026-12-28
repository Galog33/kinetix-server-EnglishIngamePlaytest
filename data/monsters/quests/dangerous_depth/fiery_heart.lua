monster("Fiery Heart", {
	health = 7500, experience = 0, speed = 0,
	outfit = { item = 391 },
	race = "undead",
	pushes_creatures = false,

	retarget = { every = 4, chance = 1 },
	steady = 95,

	resists = { fire = 100 },
	absorbs = { fire = 100 },

	attacks = {
		{ "aggressivelavawave", damage = { 0, 550 }, chance = 30 },
	},

	armor = 30, defense = 30,
})
