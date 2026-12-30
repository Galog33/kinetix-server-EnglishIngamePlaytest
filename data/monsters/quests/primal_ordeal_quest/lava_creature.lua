monster("Lava Creature", {
	health = 9000, experience = 0, speed = 175,
	outfit = { look = 1414 },
	race = "fire",
	corpse = 39230, -- charged flame

	retarget = { every = 2, chance = 20 },
	steady = 98,

	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 675, 1600 } },
		{ element = "fire", damage = { 900, 1200 }, every = 3.1, chance = 40, length = 5, effect = "smoke" },
		{ element = "energy", damage = { 350, 475 }, every = 3.7, chance = 30, radius = 3, effect = "red magic" },
	},

	defense = 65, mitigation = 3.19,
	defenses = {
		{ heals = { 400, 500 }, every = 3, chance = 35, effect = "blue magic" },
		{ hastens = { by = 0.32, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
