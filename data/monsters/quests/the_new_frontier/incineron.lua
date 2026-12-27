monster("Incineron", {
	description = "Incineron",
	health = 7000, experience = 3500, speed = 130,
	outfit = { look = 243 },
	race = "fire",
	corpse = 6323,
	light = { level = 5, color = 212 },

	retarget = { every = 2, chance = 9 },

	resists = { energy = 20, fire = 100, ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "fire", damage = { 700, 1025 }, chance = 35, length = 8, spread = 3, effect = "fire area" },
		{ element = "fire", damage = { 0, 395 }, chance = 35, range = 7, radius = 7, effect = "fire area" },
	},

	armor = 25, defense = 25,
})
