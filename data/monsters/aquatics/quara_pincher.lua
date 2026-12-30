monster("Quara Pincher", {
	health = 1800, experience = 1500, speed = 198,
	outfit = { look = 77 },
	corpse = 6063,
	light = { level = 2, color = 35 },
	pushes_creatures = false,

	bestiary = {
		number = 245, class = "aquatic", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Calassa, Frozen Trench, Yalahar (Sunken Quarter).",
	},

	prefers = { nearest = 100 },
	avoids = { "energy", "poison" },

	says = { "Clank! Clank!", "Clap!", "Crrrk! Crrrk!" },

	loot = {
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 50 },
		{ "platinum coin", chance = 40 },
		{ "quara pincers", chance = 14.285 },
		{ "great health potion", chance = 10.63 },
		{ "small ruby", chance = 7.761, count = 2 },
		{ "halberd", chance = 6.861 },
		{ "shrimp", chance = 5.245, count = 5 },
		{ "fish fin", chance = 1.6 },
		{ "warrior helmet", chance = 1.46 },
		{ "crown armor", chance = 0.28 },
		{ "glacier robe", chance = 0.12 },
		{ "giant shrimp", chance = 0.04 },
	},

	resists = { energy = -25, earth = -10, fire = 100, ["life drain"] = 100, drown = 100, ice = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 342 }, effect = "blood" },
		{ slows = { by = 0.6, lasts = 3 }, chance = 20, range = 1, effect = "red magic" },
	},

	armor = 85, defense = 50, mitigation = 1.56,
})
