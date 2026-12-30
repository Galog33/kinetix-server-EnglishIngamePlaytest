monster("Askarak Demon", {
	health = 1500, experience = 900, speed = 115,
	outfit = { look = 420 },
	race = "venom",
	corpse = 12659,
	prey = false,

	bestiary = {
		number = 727, class = "demon", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Demonwar Crypt teleporter before vampire shield quest.",
	},

	steady = 80,
	avoids = { "fire" },

	shouts = { "DEATH TO THE SHABURAK!", "GREEN WILL RULE!", "ONLY WE ARE TRUE DEMONS!", "RED IS MAD!", "WE RULE!" },

	loot = {
		{ "piggy bank", chance = 1.052 },
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 40, count = 35 },
		{ "small emerald", chance = 6.25, count = 4 },
		{ 3051, chance = 0.961 }, -- energy ring
		{ "brown mushroom", chance = 3.846, count = 5 },
		{ "magic sulphur", chance = 0.102 },
		{ "assassin star", chance = 4.761, count = 5 },
		{ "mastermind potion", chance = 0.431 },
		{ "strong health potion", chance = 5.263 },
		{ "strong mana potion", chance = 5.263 },
		{ "terra legs", chance = 0.123 },
		{ "springsprout rod", chance = 0.512 },
	},

	resists = { energy = 60, earth = 100, fire = -25, ice = 60, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 143 } },
		{ element = "earth", damage = { 20, 60 }, chance = 20, range = 7, radius = 6, effect = "green rings", missile = "poison" },
		{ "askarak wave", damage = { 75, 140 }, chance = 15 },
		{ element = "earth", damage = { 130, 170 }, chance = 10, length = 4, effect = "green rings" },
		{ slows = { by = 0.6, lasts = 15 }, chance = 10, radius = 1, effect = "red magic", aim = "target" },
	},

	armor = 35, defense = 15, mitigation = 1.65,
})
