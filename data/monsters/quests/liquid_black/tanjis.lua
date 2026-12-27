monster("Tanjis", {
	description = "Tanjis",
	health = 30000, experience = 15000, speed = 280,
	outfit = { look = 446 },
	corpse = 13801,
	reward_boss = true,

	boss = { number = 775, rank = "bane" },

	retarget = { every = 2, chance = 50 },
	flees_below = 60, steady = 95,
	events = { "DeeplingBossDeath" },

	shouts = { "JAU QJELL, JAKHN JEH KENH!!" },

	loot = {
		{ "depth ocrea", chance = 1.2 },
		{ "ornate mace", chance = 1.1, unique = true },
		{ "ornate shield", chance = 1.1 },
	},

	resists = { physical = -1, energy = 10, earth = -5, fire = 100, ice = 100, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 600 } },
		{ element = "mana drain", damage = { 200, 600 }, every = 2.5, chance = 20, range = 7, radius = 4, effect = "biting plant", missile = "poison", aim = "target" },
		{ element = "ice", damage = { 200, 400 }, every = 3.5, chance = 27, range = 7, radius = 4, effect = "ice area", missile = "ice", aim = "target" },
		{ element = "ice", damage = { 100, 400 }, every = 3.5, chance = 15, range = 1, radius = 1, aim = "target" },
		{ element = "drown", damage = { 200, 500 }, every = 2.3, chance = 11, range = 7, radius = 4, effect = "water splash", missile = "ice", aim = "target" },
		{ element = "mana drain", damage = { 200, 600 }, every = 2.3, chance = 14, range = 7, radius = 7, effect = "bubbles" },
		{ element = "physical", damage = { 100, 400 }, chance = 10, range = 7, radius = 1, missile = "large rock", aim = "target" },
		{ element = "death", damage = { 300, 800 }, every = 1.2, chance = 7, length = 8, spread = 3, effect = "small clouds" },
		{ element = "energy", damage = { 200, 500 }, chance = 14, length = 8, spread = 3, effect = "purple energy" },
		{ slows = { by = 0.6, lasts = 15 }, every = 2.15, chance = 16, range = 7, radius = 1, aim = "target" },
	},

	armor = 40, defense = 40,
	defenses = {
		{ heals = { 800, 1100 }, every = 3, chance = 40, effect = "blue magic" },
	},
})
