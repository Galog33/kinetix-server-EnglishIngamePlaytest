monster("Risen Soldier", {
	health = 6000, experience = 0, speed = 110,
	outfit = { look = 306 },
	race = "undead",

	prefers = { nearest = 100 },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "physical", damage = { 0, 435 }, chance = 20, range = 7, missile = "whirling sword" },
	},

	armor = 45, defense = 45,
	defenses = {
		{ invisible = 10, chance = 15, effect = "blue magic" },
	},
})
