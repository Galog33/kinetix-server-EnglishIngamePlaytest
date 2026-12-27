monster("Lava Lurker Attendant", {
	health = 3000, experience = 0, speed = 175,
	outfit = { look = 1041 },
	race = "fire",
	corpse = 27586,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "energy", "poison" },

	resists = { ice = -1 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "fire", damage = { 90, 175 }, every = 1, chance = 12, radius = 4, effect = "fire area" },
	},

	armor = 28, defense = 33,
})
