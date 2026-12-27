monster("Plant Attendant", {
	health = 90, experience = 0, speed = 70,
	outfit = { look = 567 },
	race = "undead",
	corpse = 19041,
	pushes_creatures = false,

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 90 } },
		{ element = "physical", damage = { 0, 15 }, chance = 15, range = 7, missile = "small stone" },
		{ slows = { by = 0.6, lasts = 9 }, chance = 20, radius = 3, effect = "small plants" },
	},

	armor = 10, defense = 10,
})
