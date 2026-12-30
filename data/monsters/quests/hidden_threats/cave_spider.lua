monster("Cave Spider", {
	description = "cave spider",
	health = 1800, experience = 2000, speed = 60,
	outfit = { look = 38 },
	race = "venom",
	corpse = 27707,
	reward_boss = true,

	prefers = { nearest = 100 },
	steady = 70,
	avoids = { "fire" },

	loot = {
		{ "gold coin", chance = 99.99, count = 76 },
		{ "platinum coin", chance = 82 }, -- ASSUMED(15.40): the chance
		{ "strong health potion", chance = 50 },
		{ "small diamond", chance = 50, count = 3 },
		{ "black pearl", chance = 16.67 },
		{ "spider silk", chance = 16.67 },
	},

	resists = { earth = 100, fire = -30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 }, over_time = { condition = "poison", total = 160, every = 4 } },
		{ leaves = "poison field", chance = 10, range = 7, radius = 1, missile = "poison", aim = "target" },
		{ element = "earth", damage = { 40, 70 }, chance = 10, range = 7, radius = 1, missile = "poison", aim = "target" },
	},

	armor = 30, mitigation = 1.66,
	defenses = {
		{ hastens = { by = 0.39, lasts = 5 }, chance = 15, effect = "red magic" },
	},

	summons = {
		most = 2,
		{ "Poison Spider", chance = 10 },
	},
})
