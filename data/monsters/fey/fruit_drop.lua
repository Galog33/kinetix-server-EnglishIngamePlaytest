monster("Fruit Drop", {
	health = 63, experience = 18, speed = 140,
	outfit = { look = 1754 },
	race = "undead",
	corpse = 48366,
	illusionable = true, pushable = true, hostile = false, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 2565, class = "fey", kills = { 5, 10, 25 }, points = 1, stars = 0,
		places = "Candia",
	},

	retarget = { every = 4, chance = 20 },
	prefers = { nearest = 100 },
	flees_below = 63,

	says = { "You're very sweet!", "Have you ever seen the Big Ice Cream Machine?", "Hello, sweetie!" },

	resists = { energy = 10, earth = 5, ice = 10, holy = 5, death = -5 },

	attacks = {
		{ "melee", damage = { 0, 1 } },
	},

	armor = 8, defense = 5, mitigation = 0.56,
})
