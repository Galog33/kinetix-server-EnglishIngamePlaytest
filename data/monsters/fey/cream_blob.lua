monster("Cream Blob", {
	health = 76, experience = 21, speed = 135,
	outfit = { look = 1757 },
	race = "undead",
	corpse = 48382,
	illusionable = true, pushable = true, hostile = false, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 2568, class = "fey", kills = { 5, 10, 25 }, points = 1, stars = 0,
		places = "Candia",
	},

	retarget = { every = 4, chance = 20 },
	prefers = { nearest = 100 },
	flees_below = 76,

	says = {
		"Just taking a walk, friend.",
		"Work in the Chocolate Mines? No, no, leave it to the sugar cubes.",
		"Nothing better than to lie on the vanilla sugar beach on a sunny day.",
	},

	resists = { earth = 25, fire = -15, ice = 15, holy = 10, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 1 } },
	},

	armor = 7, defense = 5, mitigation = 0.56,
})
