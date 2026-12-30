monster("Shaburak Prince", {
	health = 2600, experience = 2300, speed = 125,
	outfit = { look = 418 },
	race = "fire",
	corpse = 12834,
	prey = false,

	bestiary = {
		number = 726, class = "demon", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Demonwar Crypt",
	},

	steady = 80,
	avoids = { "poison" },

	shouts = {
		"GREEN IS MEAN!",
		"WE RULE!",
		"POWER TO THE SHABURAK!",
		"DEATH TO THE ASKARAK!",
		"ONLY WE ARE TRUE DEMONS!",
	},

	loot = {
		{ "small ruby", chance = 12.5, count = 5 },
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 78 },
		{ "platinum coin", chance = 33.333, count = 4 },
		{ 3049, chance = 5 }, -- stealth ring
		{ "wand of inferno", chance = 0.892 },
		{ "steel boots", chance = 0.089 },
		{ "brown mushroom", chance = 4.545 },
		{ "magic sulphur", chance = 0.534 },
		{ "butcher's axe", chance = 0.357 },
		{ "bullseye potion", chance = 0.714 },
		{ "strong health potion", chance = 14.285 },
		{ "strong mana potion", chance = 14.285 },
		{ "magma coat", chance = 0.714 },
		{ "demonic finger", chance = 0.178 },
	},

	resists = { energy = 70, earth = -15, fire = 100, ice = 70, holy = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 319 } },
		{ element = "fire", damage = { 40, 90 }, chance = 20, range = 7, radius = 6, effect = "fire attack", missile = "fire" },
		{ "shaburak wave", damage = { 100, 200 }, chance = 15 },
		{ element = "fire", damage = { 150, 250 }, chance = 10, length = 4, effect = "burning" },
		{ slows = { by = 0.7, lasts = 15 }, chance = 15, radius = 1, effect = "red magic", aim = "target" },
	},

	armor = 45, defense = 30, mitigation = 2.09,
	defenses = {
		{ heals = { 100, 150 }, chance = 15, effect = "blue magic" },
	},
})
