monster("Wild Knowledge", {
	health = 2000, experience = 0, speed = 25,
	outfit = { look = 293 },
	race = "venom",

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	resists = { energy = 50, earth = -40, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "energy", damage = { 0, 705 }, every = 1, chance = 25, missile = "energy ball" },
	},

	armor = 28, defense = 33,
})
