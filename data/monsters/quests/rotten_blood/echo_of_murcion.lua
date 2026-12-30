-- ASSUMED(15.40): its hit points, how often it does each thing and how much it hurts.
monster("Echo Of Murcion", {
	description = "an echo of Murcion",
	health = 90000, experience = 0, speed = 100,
	outfit = { look = 1669 },
	race = "undead",

	retarget = { every = 2.5, chance = 40 },
	steady = 98,

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 750, 1750 } },
		{ element = "death", damage = { 950, 2000 }, every = 2.7, chance = 25, range = 7, radius = 5, effect = "death area", aim = "target" },
		{ element = "physical", damage = { 1100, 1600 }, every = 3.3, chance = 25, length = 8, effect = "explosion hit" },
		{ "growing hex", chance = 15, range = 7 },
		{ "bloodjaw root", chance = 10, range = 7 },
		{ "bloodjaw fear", chance = 10, range = 7 },
	},

	defense = 65, mitigation = 3.19,
	defenses = {
		{ heals = { 400, 500 }, every = 3, chance = 35, effect = "blue magic" },
		{ hastens = { by = 0.32, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
