monster("Snake Thing", {
	description = "Snake Thing",
	health = 70000, experience = 8400, speed = 120,
	outfit = { look = 220 },
	race = "venom",
	reward_boss = true,

	retarget = { every = 2, chance = 10 },
	events = { "ZalamonDeath" },

	shouts = { "POWER! I SEED MORE POWER!" },

	resists = { energy = -10, earth = 100, fire = -10, ice = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "earth", damage = { 0, 500 }, chance = 35, length = 8, spread = 3, effect = "poison area" },
		{ element = "mana drain", damage = { 0, 2398 }, chance = 20, length = 8, spread = 3, effect = "red sound" },
		-- poison
		{ over_time = { condition = "poison", total = { 30, 60 }, every = 2 }, chance = 30, radius = 6, effect = "poison area" },
	},

	armor = 45, defense = 30,
	defenses = {
		{ heals = { 150, 450 }, chance = 25, effect = "blue magic" },
	},
})
