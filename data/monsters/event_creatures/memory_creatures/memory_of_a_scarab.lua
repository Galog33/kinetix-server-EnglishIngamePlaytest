monster("Memory of a Scarab", {
	health = 3620, experience = 1590, speed = 109,
	outfit = { look = 79 },
	race = "venom",
	corpse = 6021,

	prefers = { nearest = 70, weakest = 20, random = 10 },
	steady = 80,

	loot = {
		{ "gold coin", chance = 100, count = 155 },
		{ 3046, chance = 11.48 }, -- magic light wand
		{ "plate armor", chance = 10.3 },
		{ "scarab coin", chance = 7.692, count = 2 },
		{ "small amethyst", chance = 5, count = 4 },
		{ "small emerald", chance = 4.81, count = 3 },
		{ "scarab amulet", chance = 3.41 },
		{ "special fx box", chance = 1.5 },
		{ 3025, chance = 1.39 }, -- ancient amulet
		{ "springsprout rod", chance = 0.955 },
		{ "bottle of champagne", chance = 0.697 },
		{ "strong health potion", chance = 0.66 },
		{ "scarab shield", chance = 0.637 },
		{ "daramian waraxe", chance = 0.348 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 130 }, over_time = { condition = "poison", total = 56, every = 4 } },
		{ element = "earth", damage = { 15, 145 }, chance = 20, range = 7, effect = "poison area", missile = "poison" },
		{ slows = { by = 0.7, lasts = 25 }, chance = 15, range = 7, effect = "poison area", missile = "poison" },
		-- poison
		{ over_time = { condition = "poison", total = { 70, 150 }, every = 2 }, chance = 30, radius = 5, effect = "poison area" },
	},

	armor = 30, defense = 30, mitigation = 1.75,
	defenses = {
		{ hastens = { by = 0.38, lasts = 5 }, chance = 15, effect = "red magic" },
	},

	summons = {
		most = 2,
		{ "Larva", chance = 10, most = 3 },
	},
})
