monster("Vampiric Blood", {
	health = 3500, experience = 0, speed = 75,
	outfit = { look = 1041 },
	race = "fire",

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "fire", damage = { 250, 300 }, every = 1, chance = 15, range = 7, length = 3, effect = "burning" },
		{ element = "fire", damage = { 0, 100 }, every = 1, chance = 12, range = 7, length = 6, effect = "burning" },
	},

	armor = 45, defense = 33,
})
