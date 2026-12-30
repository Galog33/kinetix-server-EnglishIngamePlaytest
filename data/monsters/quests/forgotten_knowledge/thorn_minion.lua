monster("Thorn Minion", {
	health = 3500, experience = 1600, speed = 75,
	outfit = { look = 717 },
	race = "venom",

	retarget = false,
	flees_below = 15,

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 264 } },
		{ element = "earth", damage = { 100, 195 }, chance = 15, range = 7, effect = "green rings", missile = "poison" },
		{ slows = { by = 0.8, lasts = 30 }, chance = 15, range = 7, effect = "green rings", missile = "poison" },
		{ element = "physical", damage = { 200, 280 }, chance = 20, radius = 4, effect = "groundshaker" },
		{ element = "death", damage = { 200, 400 }, chance = 10, length = 4, effect = "biting plant" },
	},

	armor = 20, defense = 20, mitigation = 1.58,
	defenses = {
		{ hastens = { by = 0.25, lasts = 4 }, chance = 30, effect = "green magic" },
	},
})
