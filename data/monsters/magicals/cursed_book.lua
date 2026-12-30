monster("Cursed Book", {
	health = 20000, experience = 13345, speed = 220,
	outfit = { look = 1061, head = 79, body = 81, legs = 93 },
	race = "ink",
	corpse = 28590,

	bestiary = {
		number = 1655, class = "inkborn", kills = { 100, 1000, 2500 }, points = 50, stars = 4, occurrence = "uncommon",
		places = "Secret Library (earth section).",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "energy" },

	says = { "*grickl grickl grickl*", "The intruders must be cursed!" },

	loot = {
		{ "platinum coin", chance = 75.7, count = 15 },
		{ 28569, chance = 64.5, count = 4 }, -- book page
		{ "small diamond", chance = 49.4, count = 7 },
		{ 28566, chance = 37.2 }, -- silken bookmark
		{ "small topaz", chance = 26.8, count = 5 },
		{ "small stone", chance = 19.1, count = 10 },
		{ "protection amulet", chance = 10 },
		{ "diamond sceptre", chance = 6.39 },
		{ "terra boots", chance = 5.17 },
		{ "terra amulet", chance = 4.05 },
		{ "terra hood", chance = 3.93 },
		{ "stone skin amulet", chance = 2.14 },
		{ "sacred tree amulet", chance = 1.95 },
		{ "terra legs", chance = 1.01 },
		{ "springsprout rod", chance = 0.35 },
		{ "terra mantle", chance = 0.25 },
		{ "swamplair armor", chance = 0.25 },
	},

	resists = { energy = -10, earth = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 200 } },
		{ element = "physical", damage = { 400, 680 }, every = 1, chance = 15, range = 7, missile = "earth arrow" },
		{ element = "life drain", damage = { 400, 575 }, every = 1, chance = 10, length = 5, effect = "poison area" },
		{ element = "physical", damage = { 230, 880 }, every = 1, chance = 12, range = 7, radius = 3, effect = "groundshaker" },
	},

	armor = 82, defense = 40, mitigation = 3.45,
})
