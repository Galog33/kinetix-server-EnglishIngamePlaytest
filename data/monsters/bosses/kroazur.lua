monster("Kroazur", {
	description = "Kroazur",
	health = 3000, experience = 2700, speed = 250,
	outfit = { look = 842, body = 114, legs = 94, feet = 80, addons = 2 },
	race = "undead",
	corpse = 6324,
	reward_boss = true,

	boss = { number = 1515, rank = "bane" },

	retarget = { every = 2, chance = 20 },
	steady = 98,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "fairy wings" },
		{ "gold coin", count = 365 },
		{ "platinum coin", count = 7 },
		{ "red crystal fragment", chance = 100 },
		{ "strong health potion", chance = 91.46, count = 2 },
		{ "great health potion", chance = 76.33, count = 3 },
		{ "ancient coin", chance = 46.98, count = 3 },
		{ "gemmed figurine", chance = 32.03 },
		{ "small enchanted ruby", chance = 27.6 },
		{ "small enchanted amethyst", chance = 25.5, count = 5 },
		{ "small enchanted emerald", chance = 24.8, count = 5 },
		{ "small enchanted sapphire", chance = 22.1 },
		{ "silver token", chance = 10.14 },
		{ "assassin star", chance = 8.54 },
		{ "cluster of solace", chance = 8.19 },
		{ "gold token", chance = 6.58 },
		{ "gold ingot", chance = 6.41 },
		{ "nightmare blade", chance = 3.02 },
	},

	resists = { energy = 20, earth = 80, fire = 55, ice = 10, holy = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 650 }, every = 0.2, chance = 20 },
		{ element = "death", damage = { 300, 500 }, every = 0.2, chance = 20 },
		{ element = "death", damage = { 200, 300 }, every = 0.5, chance = 10, length = 8, effect = "death area" },
		{ element = "death", damage = { 250, 300 }, every = 0.5, chance = 10, radius = 8, effect = "death area" },
	},

	armor = 55, defense = 65,
	defenses = {
		{ heals = { 400, 500 }, every = 3, chance = 35, effect = "blue magic" },
		{ hastens = { by = 0.32, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
