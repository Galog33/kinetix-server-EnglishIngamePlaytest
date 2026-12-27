monster("Ichgahal", {
	description = "Ichgahal",
	health = 350000, experience = 3250000, speed = 250,
	outfit = { look = 1665 },
	race = "undead",
	corpse = 44018,
	reward_boss = true,

	boss = { number = 2364, rank = "nemesis" },

	retarget = { every = 10, chance = 20 },
	steady = 98,
	events = { "RottenBloodBossDeath" },

	says = { "Rott!!", "Putrefy!", "Decay!" },

	loot = {
		{ "crystal coin", chance = 12.13, count = 115 },
		{ "ultimate spirit potion", chance = 5.95, count = 153 },
		{ "mastermind potion", chance = 12.16, count = 45 },
		{ "yellow gem", chance = 7.672, count = 5 },
		{ "amber with a bug", chance = 5.996, count = 2 },
		{ "ultimate mana potion", chance = 10.904, count = 179 },
		{ "violet gem", chance = 11.991, count = 4 },
		{ "raw watermelon tourmaline", chance = 5.634, count = 2 },
		{ 3039, chance = 7.509 }, -- red gem
		{ "supreme health potion", chance = 12.147, count = 37 },
		{ "berserk potion", chance = 12.428, count = 45 },
		{ "amber with a dragonfly", chance = 5.37 },
		{ "gold ingot", chance = 9.479 },
		{ "blue gem", chance = 6.967 },
		{ "bullseye potion", chance = 11.44, count = 36 },
		{ "putrefactive figurine", chance = 9.475 },
		{ "ichgahal's fungal infestation", chance = 6.559 },
		{ "white gem", chance = 11.254, count = 3 },
		{ 43895, chance = 0.299 }, -- Bag you covet
	},

	resists = { physical = 15, energy = 15, earth = 15, fire = 15, ice = 15, holy = 15, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 1500, 2300 }, every = 3 },
		{ element = "physical", damage = { 700, 1000 }, every = 1, chance = 10, length = 12, effect = "agony" },
		{ element = "mana drain", damage = { 2300, 2600 }, chance = 20, length = 12, effect = "pink vortex" },
		{ element = "fire", damage = { 900, 1500 }, chance = 20, length = 6, effect = "fire area" },
		{ slows = { by = 0.6, lasts = 15 }, chance = 35, radius = 8, effect = "red magic" },
		{ "ichgahal hex", every = 4, chance = 25, range = 7 },
	},

	armor = 105, defense = 105,
	defenses = {
		{ heals = { 800, 1200 }, every = 3, chance = 10, effect = 236 },
	},

	summons = {
		most = 8,
		{ "Mushroom", every = 5, chance = 30 },
	},
})
