monster("Diseased Dan", {
	description = "Diseased Dan",
	health = 800, experience = 300, speed = 75,
	outfit = { look = 299 },
	race = "venom",
	corpse = 8123,
	light = { level = 4, color = 30 },
	reward_boss = true, pushes_creatures = false,

	boss = { number = 486, rank = "bane" },

	retarget = false,
	flees_below = 1, steady = 95,
	avoids = { "fire", "energy", "poison" },
	events = { "DiseasedTrioDeath" },

	says = {
		"Can't think ... must kill!",
		"Where ... where am I?",
		"Is that you, Tom?",
		"Phew, what an awful smell ... oh, that's me.",
	},

	loot = {
		{ "gold coin", chance = 28, count = 21 },
	},

	resists = { physical = -5, energy = -10, earth = 20, fire = 35, ice = -5, holy = -5, death = 5 },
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
