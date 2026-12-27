monster("Lizard High Guard", {
	health = 1800, experience = 1450, speed = 119,
	outfit = { look = 337 },
	corpse = 10355,
	pushes_creatures = false,

	bestiary = {
		number = 625, class = "reptile", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Zzaion, Zao Palace and its antechambers, Muggy Plains, Zao Orc Land (single spawn in fort), Corruption Hole, Razachai, Temple of Equilibrium, Northern Zao Plantations.",
	},

	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	says = { "Hizzzzzzz!", "To armzzzz!", "Engage zze aggrezzor!" },

	loot = {
		{ "gold coin", chance = 32, count = 100 },
		{ "gold coin", chance = 32, count = 100 },
		{ "gold coin", chance = 32, count = 27 },
		{ "small emerald", chance = 2.52, count = 4 },
		{ "platinum coin", chance = 4.9, count = 2 },
		{ "tower shield", chance = 1.04 },
		{ "lizard leather", chance = 1 },
		{ "lizard scale", chance = 0.97 },
		{ "strong health potion", chance = 11.925 },
		{ "great health potion", chance = 7.07 },
		{ "red lantern", chance = 1.22 },
		{ "bunch of ripe rice", chance = 4.95 },
		{ "zaoan armor", chance = 0.08 },
		{ "zaoan shoes", chance = 0.7 },
		{ "zaoan legs", chance = 0.72 },
		{ "spiked iron ball", chance = 7 },
		{ "high guard flag", chance = 2.99 },
		{ "high guard shoulderplates", chance = 8.15 },
	},

	resists = { earth = 100, fire = 45, ice = -10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 306 } },
	},

	armor = 40, defense = 35, mitigation = 1.18,
	defenses = {
		{ heals = { 25, 75 }, chance = 10, effect = "green magic" },
	},
})
