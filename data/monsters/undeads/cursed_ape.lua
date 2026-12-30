monster("Cursed Ape", {
	health = 1700, experience = 2000, speed = 108,
	outfit = { look = 1592 },
	corpse = 42073,

	bestiary = {
		number = 2347, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Iksupan",
	},

	prefers = { nearest = 100 },

	loot = {
		{ "gold coin", chance = 73.4, count = 100 },
		{ "platinum coin", chance = 57.4, count = 2 },
		{ 3587, chance = 49.8, count = 12 }, -- banana
		{ "kongra's shoulderpad", chance = 13.89 },
		{ "small amethyst", chance = 8.14 },
		{ "protection amulet", chance = 2.75 },
		{ "plate armor", chance = 1.63 },
		{ "ape fur", chance = 1.25 },
		{ "stone skin amulet", chance = 0.884 },
		{ "health potion", chance = 0.5 },
		{ 3050, chance = 0.38 }, -- power ring
		{ 3093, chance = 0.25 }, -- club ring
	},

	resists = { energy = 5, earth = 10, fire = 20, ice = -5, holy = -25, death = 40 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 498 } },
		{ element = "death", damage = { 210, 225 }, chance = 30, radius = 2, effect = "death area" },
	},

	armor = 38, defense = 25, mitigation = 2.18,
})
