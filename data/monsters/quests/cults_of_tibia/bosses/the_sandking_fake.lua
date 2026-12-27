monster("The Sandking Fake", {
	name = "The Sandking",
	description = "The Sandking",
	health = 50000, experience = 0, speed = 125,
	outfit = { look = 1013 },
	race = "venom",
	corpse = 25866,
	pushes_items = false, pushes_creatures = false,

	retarget = { every = 5, chance = 30 },
	steady = 95,

	says = { "CREEEAK!" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "earth", damage = { 0, 500 }, chance = 20, range = 4, radius = 4, effect = "stones", aim = "target" },
		{ slows = { by = 0.65, lasts = 5 }, chance = 20, radius = 5, effect = "red magic" },
	},

	armor = 30, defense = 30,
})
