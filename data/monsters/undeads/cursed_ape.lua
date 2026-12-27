monster("Cursed Ape", {
	health = 1700, experience = 1860, speed = 108,
	outfit = { look = 1592 },
	corpse = 42073,

	bestiary = {
		number = 2347, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Iksupan",
	},

	prefers = { nearest = 100 },

	loot = {
		{ "gold coin", chance = 96.12, count = 68 },
		{ "platinum coin", chance = 96.12, count = 2 },
		{ "kongra's shoulderpad", chance = 13.89 },
		{ "small amethyst", chance = 8.14 },
		{ "protection amulet", chance = 2.75 },
		{ "plate armor", chance = 1.63 },
		{ "ape fur", chance = 1.25 },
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

	armor = 38, defense = 25, mitigation = 1.37,
})
