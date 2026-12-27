monster("Diseased Bill", {
	description = "Diseased Bill",
	health = 1000, experience = 300, speed = 75,
	outfit = { look = 299 },
	race = "venom",
	corpse = 8123,
	light = { level = 4, color = 30 },
	reward_boss = true, pushes_creatures = false,

	boss = { number = 485, rank = "bane" },

	retarget = false,
	flees_below = 1, steady = 95,
	events = { "DiseasedTrioDeath" },

	says = {
		"People like you are the plague and I'll be the cure!",
		"You all will pay for not helping me!",
		"Cough! Cough!",
		"Desolate! Everything is so desolate!",
	},

	loot = {
		{ "gold coin", chance = 28, count = 20 },
	},

	resists = { physical = 10, energy = 25, earth = 100, fire = 25, ice = 25, holy = 25, death = 75 },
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
