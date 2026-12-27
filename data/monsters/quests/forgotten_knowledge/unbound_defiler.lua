monster("Unbound Defiler", {
	health = 3650, experience = 3700, speed = 80,
	outfit = { look = 238 },
	race = "venom",
	corpse = 6532,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	flees_below = 85,

	resists = { energy = 10, earth = 100, fire = -25, ice = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 240 }, over_time = { condition = "poison", total = 150, every = 4 } },
		{ element = "earth", damage = { 160, 270 }, chance = 20, range = 7, missile = "poison" },
		-- poison
		{ over_time = { condition = "poison", total = { 400, 640 }, every = 2 }, chance = 15, range = 7, radius = 7, effect = "poison hit" },
		{ element = "earth", damage = { 120, 170 }, chance = 20, radius = 3, effect = "poison area" },
		-- poison
		{ over_time = { condition = "poison", total = { 500, 1000 }, every = 2 }, chance = 10, length = 8, spread = 3, effect = "small plants" },
		{ slows = { by = 0.7, lasts = 15 }, chance = 15, length = 8, spread = 3, effect = "small clouds" },
	},

	armor = 60, defense = 20, mitigation = 1.32,
	defenses = {
		{ heals = { 280, 350 }, chance = 10, effect = "blue magic" },
	},
})
