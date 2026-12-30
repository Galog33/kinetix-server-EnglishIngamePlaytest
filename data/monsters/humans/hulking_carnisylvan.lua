monster("Hulking Carnisylvan", {
	health = 8600, experience = 4700, speed = 110,
	outfit = { look = 1418, head = 21, body = 3, legs = 20, feet = 57 },
	corpse = 36881,
	pushes_creatures = false,

	bestiary = {
		number = 2107, class = "human", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Forest of Life.",
	},

	prefers = { nearest = 100 },
	steady = 70,

	says = { "Gaaaahnnnh.", "Hmmmmaaaan!", "Yooouuurrrsh!" },

	loot = {
		{ "platinum coin", chance = 100, count = 23 },
		{ 3115, chance = 27.67 }, -- bone
		{ "great health potion", chance = 14.99, count = 2 },
		{ "carnisylvan bark", chance = 12.1 },
		{ "carnisylvan finger", chance = 10.09 },
		{ "terra hood", chance = 7.2 },
		{ "dragonbone staff", chance = 5.19 },
		{ "terra boots", chance = 4.9 },
		{ "diamond sceptre", chance = 4.32 },
		{ "war hammer", chance = 3.75 },
		{ "knight axe", chance = 3.46 },
		{ "lightning headband", chance = 3.46 },
		{ "epee", chance = 2.59 },
		{ "human teeth", chance = 0.58 },
	},

	resists = { energy = 15, earth = 20, fire = -20, ice = -10, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ element = "earth", damage = { 350, 450 }, chance = 60, range = 5, effect = "poison area", missile = "small earth" },
		{ element = "physical", damage = { 600, 800 }, chance = 40, radius = 4, effect = "explosion hit" },
		{ element = "physical", damage = { 350, 400 }, chance = 30, length = 4, effect = "explosion hit" },
	},

	armor = 51, defense = 51, mitigation = 2.09,
})
