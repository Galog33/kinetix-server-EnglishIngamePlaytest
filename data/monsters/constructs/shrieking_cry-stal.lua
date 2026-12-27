monster("Shrieking Cry-Stal", {
	health = 20650, experience = 13560, speed = 207,
	outfit = { look = 1560, head = 85, body = 1, legs = 85, feet = 105, addons = 3 },
	race = "energy",
	corpse = 39331,

	bestiary = {
		number = 2278, class = "construct", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Crystal Enigma",
	},

	prefers = { nearest = 100 },
	distance = 3,

	says = { "La-la-la..AAAHHHH!!!" },
	shouts = { "SCREEECH..." },

	loot = {
		{ "Crystal Coin", chance = 23.44, count = 2 },
		{ "Great Spirit Potion", chance = 20.76 },
		{ "Cry-Stal", chance = 12.56, count = 2 },
		{ "Small Diamond", chance = 6.02, count = 3 },
		{ "Rusted Armor", chance = 5.58 },
		{ "Green Crystal Fragment", chance = 4.29 },
		{ "Terra Boots", chance = 4.29 },
		{ "Protection Amulet", chance = 2.27 },
		{ "Violet Gem", chance = 1.25 },
		{ "Gold Ring", chance = 0.6 },
		{ "Green Gem", chance = 0.42 },
		{ "Ring of the Sky", chance = 0.21 },
	},

	resists = { physical = 20, energy = 10, earth = -5, fire = 5, ice = 5, holy = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "energy", damage = { 650, 900 }, every = 5, chance = 47, range = 6, missile = "energy ball" },
		{ element = "death", damage = { 500, 700 }, every = 3.5, chance = 30, radius = 6, effect = "death area" },
		{ "energy chain", damage = { 425, 550 }, chance = 20, range = 3 },
		{ element = "energy", damage = { 700, 1000 }, every = 3, chance = 30, length = 5, spread = 2, effect = "purple sound" },
		{ frightens = 6, chance = 1 },
	},

	armor = 95, defense = 110, mitigation = 2.45,
})
