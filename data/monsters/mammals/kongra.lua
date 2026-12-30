monster("Kongra", {
	health = 340, experience = 115, speed = 92,
	outfit = { look = 116 },
	corpse = 6043,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 116, class = "mammal", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "In Banuta, northeast of Port Hope, Arena and Zoo Quarter.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 10,
	avoids = { "fire", "energy", "poison" },

	says = { "Ungh! Ungh!", "Hugah!", "Huaauaauaauaa!" },

	loot = {
		{ "gold coin", chance = 88, count = 40 },
		{ "banana", chance = 30, count = 12 },
		{ "kongra's shoulderpad", chance = 9.39 },
		{ "protection amulet", chance = 0.99 },
		{ "ape fur", chance = 0.98 },
		{ "plate armor", chance = 0.95 },
		{ "health potion", chance = 0.57 },
		{ 3050, chance = 0.3 }, -- power ring
		{ 3093, chance = 0.23 }, -- club ring
	},

	resists = { energy = 5, earth = 10, fire = 20, ice = -15, death = -5 },

	attacks = {
		{ "melee", damage = { 0, 60 } },
	},

	armor = 18, defense = 20, mitigation = 0.56,
	defenses = {
		{ hastens = { by = 0.26, lasts = 3 }, chance = 15, effect = "red magic" },
	},
})
