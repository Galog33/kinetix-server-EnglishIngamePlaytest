monster("Vulcongra", {
	health = 1600, experience = 1100, speed = 160,
	outfit = { look = 509 },
	race = "fire",
	corpse = 16186,

	bestiary = {
		number = 898, class = "mammal", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Hot Spot (in Gnomebase Alpha) and Lower Spike.",
	},

	flees_below = 220,
	avoids = { "energy" },

	says = { "Fuchah!", "Fuchah! Fuchah!", "Yag! Yag! Yag!" },

	loot = {
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 7 },
		{ "platinum coin", chance = 14.78 },
		{ "wand of inferno", chance = 1 },
		{ 3091, chance = 2.92 }, -- sword ring
		{ "fire sword", chance = 0.26 },
		{ "banana", chance = 10.42, count = 10 },
		{ "strong health potion", chance = 7.1 },
		{ "strong mana potion", chance = 7.1 },
		{ "magma amulet", chance = 0.97 },
		{ "magma coat", chance = 0.14 },
		{ "fiery heart", chance = 9.38 },
		{ 12600, chance = 0.94 }, -- coal
		{ "brown crystal splinter", chance = 4.85 },
		{ "red crystal fragment", chance = 2.28 },
		{ "magma clump", chance = 12.44 },
		{ "blazing bone", chance = 8.03 },
	},

	resists = { earth = 100, fire = 100, ice = -5, death = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 235 } },
		{ element = "fire", damage = { 195, 340 }, chance = 10, length = 8, effect = "explosion hit" },
		{ element = "fire", damage = { 100, 200 }, chance = 15, range = 7, missile = "fire" },
		{ "vulcongra soulfire", every = 3 },
	},

	armor = 50, defense = 35, mitigation = 2.31,
})
