monster("Bakragore", {
	description = "Bakragore",
	health = 660000, experience = 15000000, speed = 250,
	outfit = { look = 1671 },
	race = "undead",
	corpse = 44012,
	reward_boss = true,

	boss = { number = 2367, rank = "nemesis" },

	retarget = { every = 10, chance = 20 },
	steady = 98,
	events = { "RottenBloodBakragoreDeath" },

	says = {
		"Light ... darkens!",
		"Light .. the ... darkness!",
		"Darkness ... is ... light!",
		"WILL ... PUNISH ... YOU!",
		"RAAAR!",
	},

	loot = {
		{ "crystal coin", chance = 8.938, count = 165 },
		{ "ultimate mana potion", chance = 11.433, count = 198 },
		{ "giant amethyst", chance = 10.57, count = 4 },
		{ "giant topaz", chance = 10.57, count = 6 },
		{ "ultimate spirit potion", chance = 11.433, count = 45 },
		{ "giant ruby", chance = 10.57 },
		{ "giant sapphire", chance = 10.57 },
		{ "mastermind potion", chance = 10.938, count = 23 },
		{ 3039, chance = 10.57, count = 3 }, -- red gem
		{ "violet gem", chance = 10.97, count = 8 },
		{ "yellow gem", chance = 10.97, count = 9 },
		-- { name = "figurine of bakragore", chance = 10970 },
		-- { name = "bakragore's amalgamation", chance = 570 },
		{ "spiritual horseshoe", chance = 0.47 },
		{ 43895, chance = 0.36 }, -- Bag you covet
	},

	resists = { physical = 15, energy = 15, earth = 15, fire = 15, ice = 15, holy = 15, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 3000 } },
		{ element = "ice", damage = { 900, 1100 }, every = 3, chance = 35, range = 7, radius = 7, effect = "water drop", missile = "ice", aim = "target" },
		{ element = "death", damage = { 100, 1000 }, chance = 13, length = 8, effect = 252 },
		{ element = "fire", damage = { 1000, 2000 }, every = 3, chance = 30, length = 8, effect = "agony" },
		{ element = "ice", damage = { 950, 2400 }, chance = 30, range = 7, radius = 3, effect = 240, missile = "small ice", aim = "target" },
		{ element = "death", damage = { 1000, 2500 }, chance = 10, length = 8, effect = "avatar" },
	},

	armor = 135, defense = 135,
	defenses = {
		{ heals = { 2500, 3500 }, every = 3, chance = 15, effect = 236 },
		{ hastens = { by = 0.7, lasts = 6 }, every = 4, chance = 80, effect = "red magic" },
	},

	summons = {
		most = 2,
		{ "Elder Bloodjaw", chance = 20 },
	},
})
