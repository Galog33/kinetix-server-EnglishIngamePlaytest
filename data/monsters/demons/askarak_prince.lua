monster("Askarak Prince", {
	health = 2600, experience = 1700, speed = 125,
	outfit = { look = 419 },
	race = "venom",
	corpse = 12822,
	prey = false,

	bestiary = {
		number = 729, class = "demon", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Demonwar Crypt.",
	},

	steady = 80,

	shouts = { "DEATH TO THE SHABURAK!", "GREEN WILL RULE!", "ONLY WE ARE TRUE DEMONS!", "RED IS MAD!", "WE RULE!" },

	loot = {
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 86 },
		{ "small emerald", chance = 12.5, count = 5 },
		{ "platinum coin", chance = 35.333, count = 4 },
		{ 3049, chance = 4.545 }, -- stealth ring
		{ "giant sword", chance = 0.32 },
		{ "brown mushroom", chance = 6.666, count = 5 },
		{ "magic sulphur", chance = 0.74 },
		{ "mastermind potion", chance = 1.315 },
		{ "strong health potion", chance = 14.285 },
		{ "strong mana potion", chance = 14.285 },
		{ "terra mantle", chance = 0.84 },
		{ "springsprout rod", chance = 0.95 },
		{ "demonic finger", chance = 0.42 },
	},

	resists = { energy = 70, earth = 100, fire = -15, ice = 70, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 353 } },
		{ element = "earth", damage = { 70, 250 }, chance = 20, range = 7, radius = 6, effect = "green rings", missile = "poison" },
		{ "askarak wave", damage = { 100, 200 }, chance = 15 },
		{ element = "earth", damage = { 100, 200 }, chance = 15, length = 4, effect = "green rings" },
		{ slows = { by = 0.7, lasts = 15 }, chance = 15, radius = 1, effect = "red magic", aim = "target" },
	},

	armor = 45, defense = 30, mitigation = 2.09,
})
