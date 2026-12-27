monster("Diseased Fred", {
	description = "Diseased Fred",
	health = 1100, experience = 300, speed = 75,
	outfit = { look = 299 },
	race = "venom",
	corpse = 8123,
	light = { level = 4, color = 30 },
	reward_boss = true, pushes_creatures = false,

	boss = { number = 484, rank = "bane" },

	retarget = false,
	flees_below = 1, steady = 95,
	events = { "DiseasedTrioDeath" },

	says = {
		"You will suffer the same fate as I do!",
		"The pain! The pain!",
		"Stay away! I am contagious!",
		"The plague will get you!",
	},

	loot = {
		{ "gold coin", chance = 28, count = 17 },
	},

	resists = { physical = 15, energy = 15, earth = 100, fire = 15, ice = 15, holy = 15, death = 55 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 207 }, over_time = { condition = "poison", total = 4, every = 4 } },
		{ element = "life drain", damage = { 90, 140 }, effect = "red magic" },
		{ element = "physical", damage = { 100, 175 }, every = 1, chance = 40, radius = 2, effect = "poison hit", missile = "small earth" },
		{ slows = { by = 0.9, lasts = 20 }, every = 3, chance = 40, effect = "red magic" },
	},

	armor = 10, defense = 15,
	defenses = {
		{ hastens = { by = 0.31, lasts = 20 }, every = 10, chance = 40, effect = "green magic" },
		{ heals = { 50, 80 }, every = 5, chance = 60, effect = "blue magic" },
	},
})
