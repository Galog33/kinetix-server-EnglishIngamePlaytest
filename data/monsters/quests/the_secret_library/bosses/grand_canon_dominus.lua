monster("Grand Canon Dominus", {
	description = "Grand Canon Dominus",
	health = 15000, experience = 11000, speed = 105,
	outfit = { look = 1071, head = 57, body = 96, legs = 96, feet = 105 },
	corpse = 28737,
	reward_boss = true,

	boss = { number = 1584, rank = "bane" },

	prefers = { nearest = 100 },
	steady = 70,
	events = { "killingLibrary" },

	loot = {
		{ "platinum coin", count = 5 },
		{ "great health potion", count = 3 },
		{ "assassin star", count = 2 },
		{ "small amethyst", count = 2 },
		{ "golden armor", chance = 1.7 },
		{ "mastermind shield", chance = 1.1 },
		{ "patch of fine cloth", chance = 1 },
		{ 3039, chance = 1.8 }, -- red gem
		{ "violet gem", chance = 1.85 },
		{ "falcon bow", chance = 0.18 },
		{ "falcon wand", chance = 0.18 },
		{ "falcon plate", chance = 0.1 },
	},

	resists = { physical = 60, energy = 50, earth = 50, fire = 50, ice = 50, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 150, 700 } },
		{ element = "physical", damage = { 100, 720 }, chance = 20, range = 7, missile = "ethereal spear" },
		{ element = "holy", damage = { 100, 1000 }, chance = 14, length = 8, effect = "energy hit" },
		{ element = "life drain", damage = { 200, 700 }, every = 1, chance = 15, range = 5, radius = 3, effect = "holy area" },
		{ element = "life drain", damage = { 200, 700 }, every = 1, chance = 15, range = 5, radius = 3, effect = "small clouds" },
	},

	armor = 82, defense = 50,
	defenses = {
		{ heals = { 200, 550 }, chance = 20, effect = "blue magic" },
		{ hastens = { by = 0.22, lasts = 5 }, every = 1, chance = 10, effect = "poff" },
	},
})
