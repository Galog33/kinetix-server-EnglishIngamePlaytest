monster("Squire of Nictros", {
	description = "a squire of Nictros",
	health = 10000, experience = 0, speed = 90,
	outfit = { look = 306 },
	race = "undead",

	prefers = { nearest = 100 },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 } },
		{ element = "physical", damage = { 190, 335 }, chance = 20, range = 7, missile = "whirling sword" },
	},

	armor = 45, defense = 45,
	defenses = {
		{ invisible = 10, chance = 15, effect = "blue magic" },
	},
})
