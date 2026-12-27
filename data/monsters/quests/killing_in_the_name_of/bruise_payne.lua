monster("Bruise Payne", {
	description = "Bruise Payne",
	health = 1600, experience = 1000, speed = 105,
	outfit = { look = 307 },
	corpse = 8915,
	reward_boss = true,

	flees_below = 300,
	avoids = { "fire", "energy" },

	loot = {
		{ 5894, count = 2 }, -- bat wing
		{ 3051 }, -- energy ring
		{ 3031, count = 99 }, -- gold coin
		{ 9662 }, -- mutated bat ear
		{ 3033, count = 5 }, -- small amethyst
		{ 3736 }, -- star herb
		{ 3429, chance = 92 }, -- black shield
		{ 3027, chance = 85, count = 5 }, -- black pearl
		{ 7386, chance = 25 }, -- mercenary sword
		{ 9103, chance = 16 }, -- batwing hat
	},

	resists = { earth = 65, ice = 20, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 240 }, over_time = { condition = "poison", total = 6, every = 4 } },
		{ element = "earth", damage = { 70, 180 }, chance = 15, range = 7, missile = "poison" },
		{ element = "drown", damage = { 130, 237 }, chance = 15, radius = 6, effect = "white sound" },
		{ "mutated bat curse", chance = 10 },
		-- poison
		{ over_time = { condition = "poison", total = 12, every = 2 }, chance = 15, length = 4, effect = "poison area" },
	},

	armor = 20, defense = 20,
	defenses = {
		{ heals = { 80, 95 }, chance = 10, effect = "blue magic" },
	},
})
