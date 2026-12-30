monster("Askarak Lord", {
	health = 2100, experience = 1200, speed = 120,
	outfit = { look = 410 },
	race = "venom",
	corpse = 12821,
	prey = false,

	bestiary = {
		number = 728, class = "demon", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Demonwar Crypt.",
	},

	steady = 80,

	shouts = { "DEATH TO THE SHABURAK!", "GREEN WILL RULE!", "ONLY WE ARE TRUE DEMONS!", "RED IS MAD!", "WE RULE!" },

	loot = {
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 90 },
		{ "small emerald", chance = 5.882, count = 5 },
		{ "platinum coin", chance = 35.333, count = 2 },
		{ 3051, chance = 0.606 }, -- energy ring
		{ "brown mushroom", chance = 5.263, count = 5 },
		{ "magic sulphur", chance = 0.62 },
		{ "assassin star", chance = 0.07, count = 5 },
		{ "dreaded cleaver", chance = 0.03 },
		{ "mastermind potion", chance = 0.75 },
		{ "strong health potion", chance = 6.25 },
		{ "strong mana potion", chance = 7.692 },
		{ "terra mantle", chance = 0.07 },
		{ "springsprout rod", chance = 1.01 },
	},

	resists = { energy = 65, earth = 100, fire = -20, ice = 65, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 186 } },
		{ element = "earth", damage = { 40, 80 }, chance = 20, range = 7, radius = 6, effect = "green rings", missile = "poison" },
		{ "askarak wave", damage = { 95, 180 }, chance = 15 },
		{ element = "earth", damage = { 130, 180 }, chance = 10, length = 4, effect = "green rings" },
		{ slows = { by = 0.65, lasts = 15 }, chance = 15, radius = 1, effect = "red magic", aim = "target" },
	},

	armor = 40, defense = 20, mitigation = 1.87,
	defenses = {
		{ heals = { 120, 160 }, chance = 10, effect = "blue magic" },
	},
})
