monster("Truffle", {
	description = "a Truffle",
	health = 70, experience = 15, speed = 145,
	outfit = { look = 1750 },
	race = "undead",
	corpse = 48349,
	illusionable = true, pushable = true, hostile = false, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 2547, class = "fey", kills = { 5, 10, 25 }, points = 1, stars = 0,
		places = "Candia",
	},

	retarget = { every = 4, chance = 20 },
	prefers = { nearest = 100 },
	flees_below = 70,

	says = {
		"What a beautiful day in Candia.",
		"Time for a bath in the Hot Milk Springs, I guess.",
		"What should I bake next?",
	},

	resists = { earth = 30, fire = -10, ice = -5, holy = -5, death = 10 },

	attacks = {
		{ "melee", damage = { 0, 1 } },
	},

	armor = 13, defense = 5, mitigation = 0.38,
})
