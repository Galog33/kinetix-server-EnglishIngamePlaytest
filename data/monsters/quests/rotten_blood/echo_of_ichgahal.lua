monster("Echo Of Ichgahal", {
	description = "an echo of Ichgahal",
	health = 90000, experience = 0, speed = 100,
	outfit = { look = 1669 },
	race = "undead",

	retarget = { every = 2.5, chance = 40 },
	steady = 98,

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 750, 1750 } },
		{ element = "fire", damage = { 950, 2000 }, every = 2.7, chance = 37, length = 8, spread = 3, effect = "burning" },
		{ element = "physical", damage = { 1100, 1600 }, every = 3.3, chance = 37, length = 8, effect = "explosion hit" },
	},

	defense = 65, mitigation = 3.19,
	defenses = {
		{ heals = { 400, 500 }, every = 3, chance = 35, effect = "blue magic" },
		{ hastens = { by = 0.32, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
