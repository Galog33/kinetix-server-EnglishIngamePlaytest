monster("Fallen Mooh'tah Master Ghar", {
	description = "Fallen Mooh'Tah Master Ghar",
	health = 7990, experience = 4400, speed = 95,
	outfit = { look = 611 },
	corpse = 21091,
	pushes_creatures = false,

	retarget = false,
	steady = 95,
	avoids = { "fire", "energy", "poison" },

	says = {
		"I will finish you!",
		"You are no match for a master of the Mooh'Tha!",
		"I might be fallen but you will fall before me!",
	},

	resists = { fire = 60 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 525 }, over_time = { condition = "poison", total = 18, every = 4 } },
		{ element = "fire", damage = { 80, 300 }, every = 6, chance = 30, length = 8, effect = "fire area" },
		{ element = "fire", damage = { 80, 400 }, every = 3, chance = 45, radius = 5, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "death", damage = { 80, 270 }, every = 4, chance = 30, effect = "death area", missile = "death" },
		-- poison
		{ over_time = { condition = "poison", total = { 10, 200 }, every = 4.5 }, every = 4.5, chance = 40, range = 10, missile = "poison" },
		{ element = "earth", damage = { 60, 300 }, every = 5, chance = 30, length = 8, effect = "poison area" },
	},

	armor = 30, defense = 33,
})
