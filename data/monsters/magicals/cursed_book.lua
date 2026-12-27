monster("Cursed Book", {
	health = 20000, experience = 13345, speed = 220,
	outfit = { look = 1061, head = 79, body = 81, legs = 93 },
	race = "ink",
	corpse = 28590,

	bestiary = {
		number = 1655, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4, occurrence = "uncommon",
		places = "Secret Library (earth section).",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "energy" },

	loot = {
		{ 28569, chance = 10, count = 3 }, -- book page
		{ "platinum coin", chance = 10, count = 10 },
		{ 28566, chance = 10, count = 3 }, -- silken bookmark
		{ "small diamond", chance = 10, count = 7 },
		{ "small stone", chance = 10, count = 7 },
		{ "small topaz", chance = 10, count = 7 },
		{ "protection amulet", chance = 10 },
		{ "terra boots", chance = 0.35 },
		{ "terra hood", chance = 0.6 },
		{ "diamond sceptre", chance = 0.6 },
		{ "terra mantle", chance = 0.25 },
		{ "terra legs", chance = 0.25 },
		{ "terra amulet", chance = 0.5 },
		{ "stone skin amulet", chance = 0.35 },
		{ "springsprout rod", chance = 0.35 },
		{ "sacred tree amulet", chance = 0.35 },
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

	armor = 82, defense = 40, mitigation = 2.16,
})
