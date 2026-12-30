monster("Mycobiontic Beetle", {
	health = 30200, experience = 21175, speed = 230,
	outfit = { look = 1620 },
	race = "undead",
	corpse = 43555,

	bestiary = {
		number = 2375, class = "vermin", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Jaded roots",
	},

	retarget = { every = 5, chance = 10 },

	says = { "*Gzzzrl!*" },

	loot = {
		{ "crystal coin", chance = 57.7 },
		{ "ultimate health potion", chance = 24.2, count = 5 },
		{ "rotten roots", chance = 19.616 },
		{ "small ruby", chance = 18.587, count = 3 },
		{ "scarab coin", chance = 17.346, count = 3 },
		{ "buckle", chance = 17.346 },
		{ "rotten vermin ichor", chance = 17.346 },
		{ "violet gem", chance = 14.319 },
		{ "blue gem", chance = 12.048 },
		{ "organic acid", chance = 8.838 },
		{ "serpent sword", chance = 7.88 },
		{ "glacier mask", chance = 6.71 },
		{ "small sapphire", chance = 6.06 },
	},

	resists = { physical = 25, energy = -10, earth = 60, fire = 35, ice = -25, holy = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1600 } },
		{ element = "earth", damage = { 1100, 1400 }, every = 2.5, chance = 20, radius = 5, effect = "green rings", aim = "target" },
		{ element = "earth", damage = { 1200, 1600 }, chance = 15, length = 8, spread = 3, effect = "green rings" },
		{ element = "physical", damage = { 1400, 1700 }, chance = 20, radius = 5, effect = "explosion" },
		{ element = "earth", damage = { 1200, 1400 }, chance = 20, radius = 5, effect = "groundshaker" },
		{ "largepoisonring", damage = { 900, 1300 }, chance = 10 },
	},

	armor = 116, defense = 116, mitigation = 4.68,
})
