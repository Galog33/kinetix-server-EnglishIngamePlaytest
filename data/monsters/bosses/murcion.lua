monster("Murcion", {
	description = "Murcion",
	health = 350000, experience = 3250000, speed = 250,
	outfit = { look = 1664 },
	race = "undead",
	corpse = 44015,
	reward_boss = true,

	boss = { number = 2362, rank = "nemesis" },

	retarget = { every = 10, chance = 20 },
	steady = 98,
	events = { "RottenBloodBossDeath" },

	loot = {
		{ "crystal coin", chance = 10.223, count = 91 },
		{ 3039, chance = 9.044, count = 2 }, -- red gem
		{ "amber with a bug", chance = 12.11 },
		{ "amber with a dragonfly", chance = 4.486 },
		{ "bullseye potion", chance = 8.981, count = 44 },
		{ "green gem", chance = 6.443, count = 4 },
		{ "mastermind potion", chance = 7.913, count = 15 },
		{ "supreme health potion", chance = 5.156, count = 102 },
		{ "ultimate mana potion", chance = 7.292, count = 29 },
		{ "ultimate spirit potion", chance = 7.29, count = 161 },
		{ 43895, chance = 0.299 }, -- Bag you covet
	},

	resists = { physical = 15, energy = 15, earth = 15, fire = 15, ice = 15, holy = 15, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 1400, 2300 } },
		{ element = "death", damage = { 500, 900 }, chance = 20, radius = 4, effect = "small clouds" },
		{ element = "holy", damage = { 500, 900 }, chance = 20, range = 4, radius = 4, effect = 248, missile = "holy", aim = "target" },
		{ element = "ice", damage = { 1000, 1200 }, chance = 20, length = 10, effect = "giant ice" },
		{ element = "physical", damage = { 1500, 1900 }, chance = 20, length = 10, effect = "black smoke" },
		{ slows = { by = 0.6, lasts = 20 }, chance = 20, radius = 7, effect = "poff" },
	},

	armor = 105, defense = 105,
	defenses = {
		{ heals = { 800, 1500 }, every = 3, chance = 10, effect = 236 },
	},

	summons = {
		most = 8,
		{ "Mushroom", every = 5, chance = 30 },
	},
})
