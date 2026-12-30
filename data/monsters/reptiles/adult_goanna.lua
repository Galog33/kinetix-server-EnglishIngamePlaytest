monster("Adult Goanna", {
	health = 8300, experience = 6180, speed = 210,
	outfit = { look = 1195, addons = 1 },
	corpse = 31405,

	bestiary = {
		number = 1818, class = "reptile", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Kilmaresh Central Steppe, Kilmaresh Southern Steppe, Green Belt.",
	},

	prefers = { nearest = 100 },
	flees_below = 10,
	avoids = { "fire", "energy", "poison" },

	says = { "Ksss!", "Hiss!", "Tsss!" },

	loot = {
		{ "platinum coin", count = 3 },
		{ "envenomed arrow", chance = 60.12, count = 8 },
		{ "earth arrow", chance = 13.18, count = 30 },
		{ "emerald bangle", chance = 12.24 },
		{ "goanna meat", chance = 11.65 },
		{ "small enchanted emerald", chance = 10.03 },
		{ "green crystal splinter", chance = 9.1 },
		{ "small sapphire", chance = 8.73, count = 2 },
		{ "terra rod", chance = 8.25 },
		{ "red goanna scale", chance = 7.91 },
		{ "blue crystal shard", chance = 7.82 },
		{ "terra hood", chance = 6.63 },
		{ "goanna claw", chance = 6.21 },
		{ "terra amulet", chance = 6.04 },
		{ "yellow gem", chance = 4.25 },
		{ "silver brooch", chance = 4 },
		{ "green gem", chance = 3.15 },
		{ "serpent sword", chance = 2.81 },
		{ "scared frog", chance = 2.72 },
		{ "opal", chance = 2.64, count = 2 },
		{ "onyx chip", chance = 2.64 },
		{ "sacred tree amulet", chance = 2.39 },
		{ "gemmed figurine", chance = 1.53 },
		{ "small amethyst", chance = 1.36 },
		{ "fur armor", chance = 1.36 },
		{ "lizard heart", chance = 1.35 },
		{ "wood cape", chance = 1.28 },
		{ "white pearl", chance = 1.28 },
		{ "small tortoise", chance = 1.19 },
		{ "coral brooch", chance = 0.77 },
	},

	resists = { energy = -10, earth = 25 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 }, over_time = { condition = "poison", total = 200, every = 4 } },
		{ element = "earth", damage = { 300, 600 }, every = 2.5, chance = 30, range = 3, effect = "poison hit", missile = "earth" },
		{ element = "earth", damage = { 300, 380 }, every = 3, chance = 30, radius = 2, effect = "groundshaker" },
		{ element = "earth", damage = { 300, 390 }, every = 3.6, chance = 40, length = 8, spread = 3, effect = "green rings" },
	},

	armor = 84, defense = 84, mitigation = 4.15,
	defenses = {
		{ hastens = { by = 0.42, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
