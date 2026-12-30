monster("Young Goanna", {
	health = 6950, experience = 5250, speed = 190,
	outfit = { look = 1196, addons = 1 },
	corpse = 31409,

	bestiary = {
		number = 1817, class = "reptile", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Kilmaresh Central Steppe, Kilmaresh Southern Steppe, Green Belt.",
	},

	prefers = { nearest = 100 },
	flees_below = 10,
	avoids = { "fire", "energy", "poison" },

	says = { "Ksss!", "Hiss!", "Tsss!" },

	loot = {
		{ "platinum coin", count = 3 },
		{ "envenomed arrow", chance = 70.4, count = 35 },
		{ "snakebite rod", chance = 10.62 },
		{ "goanna meat", chance = 10.03 },
		{ "blue crystal shard", chance = 9.11 },
		{ "terra rod", chance = 8.94 },
		{ "blue goanna scale", chance = 8.26 },
		{ "small enchanted emerald", chance = 4.89 },
		{ "leaf star", chance = 4.55, count = 3 },
		{ "rainbow quartz", chance = 4.05, count = 3 },
		{ "onyx chip", chance = 4.05 },
		{ "goanna claw", chance = 3.88 },
		{ "violet gem", chance = 3.54 },
		{ "serpent sword", chance = 3.37 },
		{ "springsprout rod", chance = 3.37 },
		{ "yellow gem", chance = 3.29 },
		{ "green crystal shard", chance = 2.95 },
		{ "scared frog", chance = 2.61 },
		{ "silver amulet", chance = 2.28 },
		{ "terra amulet", chance = 1.43 },
		{ "blue gem", chance = 1.18 },
		{ "lizard heart", chance = 1.14 },
		{ "small tortoise", chance = 1.08 },
		{ "blue crystal splinter", chance = 1.01 },
		{ "sacred tree amulet", chance = 0.84 },
		{ "terra hood", chance = 0.485 },
		{ "wooden spellbook", chance = 0.397 },
		{ "fur armor", chance = 0.27 },
	},

	resists = { energy = -20, earth = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 }, over_time = { condition = "poison", total = 200, every = 4 } },
		{ element = "earth", damage = { 300, 490 }, every = 2.5, chance = 30, range = 3, effect = "poison hit", missile = "earth" },
		{ element = "earth", damage = { 300, 500 }, every = 3, chance = 30, radius = 1, effect = "groundshaker" },
		{ element = "earth", damage = { 300, 490 }, every = 3.5, chance = 30, length = 8, effect = "green rings" },
	},

	armor = 78, defense = 78, mitigation = 3.45,
	defenses = {
		{ hastens = { by = 0.42, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
