monster("Dreadful Harvester", {
	health = 25500, experience = 25500, speed = 160,
	outfit = { look = 300 },
	race = "undead",

	retarget = { every = 5, chance = 20 },
	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },
	steady = 80,

	says = { "Fear for your soul!", "I will harvest your soul!", "You have been chosen for a harvest!" },

	resists = { death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 320 } },
		{ element = "physical", damage = { 0, 165 }, chance = 20, range = 7, effect = "death area", missile = "sudden death" },
		{ element = "death", damage = { 350, 720 }, chance = 10, length = 8, effect = "death area" },
		{ element = "physical", damage = { 0, 300 }, chance = 15, length = 7, effect = "explosion" },
		{ element = "death", damage = { 225, 275 }, chance = 10, radius = 4, effect = "death area" },
	},

	armor = 35, defense = 35,
	defenses = {
		{ heals = { 130, 205 }, chance = 15 },
		{ hastens = { by = 0.45, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
