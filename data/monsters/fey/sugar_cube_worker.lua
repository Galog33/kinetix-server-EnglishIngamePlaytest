monster("Sugar Cube Worker", {
	health = 65, experience = 20, speed = 135,
	outfit = { look = 1756 },
	race = "undead",
	corpse = 48378,
	illusionable = true, pushable = true, hostile = false, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 2567, class = "fey", kills = { 5, 10, 25 }, points = 1, stars = 0,
		places = "Candia",
	},

	retarget = { every = 4, chance = 20 },
	prefers = { nearest = 100 },
	flees_below = 65,

	says = { "Please do not obstruct our work.", "So much work in the Chocolate Mines!", "Petulant sugar balls ..." },

	resists = { energy = -5, earth = 30, fire = -5, ice = 10 },

	attacks = {
		{ "melee", damage = { 0, 1 } },
	},

	armor = 8, defense = 5, mitigation = 0.48,
})
