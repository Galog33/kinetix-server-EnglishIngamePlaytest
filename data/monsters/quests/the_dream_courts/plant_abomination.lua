monster("Plant Abomination", {
	health = 3900, experience = 0, speed = 110,
	outfit = { look = 310 },
	race = "undead",

	steady = 85,
	events = { "dreamCourtsDeath" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 150 } },
		{ element = "mana drain", damage = { 30, 100 }, chance = 5, radius = 4, effect = "green rings" },
		{ slows = { by = 0.7, lasts = 15 }, chance = 15, length = 5, effect = "small plants" },
		{ element = "physical", damage = { 0, 100 }, chance = 15, range = 7, radius = 1, effect = "biting plant", missile = "small earth", aim = "target" },
		{ element = "earth", damage = { 55, 100 }, chance = 10, radius = 4, effect = "poison hit", aim = "target" },
		{ element = "earth", damage = 0, chance = 10, radius = 1, effect = "poison area" },
	},

	armor = 20, defense = 20,
})
