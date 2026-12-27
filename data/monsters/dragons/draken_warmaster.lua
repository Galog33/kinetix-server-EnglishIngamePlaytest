monster("Draken Warmaster", {
	health = 4150, experience = 2400, speed = 162,
	outfit = { look = 334 },
	corpse = 10190,
	pushes_creatures = false,

	bestiary = {
		number = 617, class = "dragon", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Zao Palace, Chazorai, Razzachai, and Zzaion.",
	},

	prefers = { nearest = 100 },

	says = { "Attack aggrezzively! Dezztroy zze intruderzz!", "Hizzzzzz!" },

	loot = {
		{ "gold coin", chance = 97.49, count = 197 },
		{ "platinum coin", chance = 47.64, count = 5 },
		{ "meat", chance = 30.39 },
		{ "bone shoulderplate", chance = 12.84 },
		{ "zaoan halberd", chance = 8.93 },
		{ "warmaster's wristguards", chance = 7.02 },
		{ "great health potion", chance = 3.71, count = 3 },
		{ "ultimate health potion", chance = 3.41 },
		{ "zaoan shoes", chance = 2.61 },
		{ "tower shield", chance = 2.31 },
		{ "small ruby", chance = 1.81, count = 5 },
		{ "zaoan legs", chance = 1.3 },
		{ "zaoan armor", chance = 0.6 },
		{ "drakinata", chance = 0.6 },
		{ "ring of the sky", chance = 0.22 },
	},

	resists = { energy = 5, earth = 100, fire = 100, ice = -5, holy = 5, death = 50 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ element = "fire", damage = { 240, 520 }, chance = 10, length = 4, spread = 3, effect = "explosion hit" },
	},

	armor = 55, defense = 40,
	defenses = {
		{ heals = { 510, 600 }, chance = 10, effect = "blue magic" },
	},
})
