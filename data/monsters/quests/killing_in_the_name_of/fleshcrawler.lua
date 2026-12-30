monster("Fleshcrawler", {
	description = "Fleshcrawler",
	health = 1450, experience = 1000, speed = 115,
	outfit = { look = 79 },
	race = "venom",
	corpse = 6021,
	reward_boss = true,

	steady = 80,
	avoids = { "fire", "energy" },

	loot = {
		{ 9631 }, -- scarab pincers
		{ 3035, chance = 98.89, count = 15 }, -- platinum coin
		{ 3042, chance = 98.89, count = 2 }, -- scarab coin
		{ 3032, chance = 88.89, count = 3 }, -- small emerald
		{ 3033, chance = 87.22, count = 4 }, -- small amethyst
		{ 8084, chance = 75.56 }, -- springsprout rod
		{ 3018, chance = 52.22 }, -- scarab amulet
		{ 3025, chance = 45.56 }, -- ancient amulet
		{ 3440, chance = 43.89 }, -- scarab shield
		{ 236, chance = 43.33 }, -- strong health potion
		{ 7426, chance = 30.56 }, -- amber staff
		{ 11468, chance = 14.44 }, -- ornamented brooch
		{ 811, chance = 11.11 }, -- terra mantle
		{ "knight armor", chance = 3 }, -- ASSUMED(15.40): the chance
	},

	resists = { fire = -15, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 330 } },
		{ element = "earth", damage = { 0, 150 }, chance = 20, range = 7, effect = "poison area", missile = "poison" },
		{ slows = { by = 0.7, lasts = 25 }, chance = 15, range = 7, effect = "poison area", missile = "poison" },
		-- poison
		{ over_time = { condition = "poison", total = { 0, 520 }, every = 2 }, chance = 30, radius = 5, effect = "poison area" },
	},

	armor = 30, defense = 30, mitigation = 1.53,

	summons = {
		most = 3,
		{ "Larva", chance = 10 },
	},
})
