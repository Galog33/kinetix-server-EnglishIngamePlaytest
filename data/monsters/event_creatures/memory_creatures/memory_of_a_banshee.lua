monster("Memory of a Banshee", {
	health = 3600, experience = 1430, speed = 110,
	outfit = { look = 78 },
	race = "undead",
	corpse = 6019,

	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },
	flees_below = 500,

	loot = {
		{ "candlestick", chance = 70 },
		{ "gold coin", chance = 33.8 },
		{ "silver amulet", chance = 8.7 },
		{ "simple dress", chance = 6.9 },
		{ 3007, chance = 4.23 }, -- crystal ring
		{ "special fx box", chance = 2.82 },
		{ "bottle of champagne", chance = 2.82 },
		{ "wedding ring", chance = 2.82 },
		{ "stone skin amulet", chance = 1.41 },
		{ "strong mana potion", chance = 1.41 },
		{ "poison dagger", chance = 1.41 },
		{ 2949, chance = 1.41 }, -- lyre
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 }, over_time = { condition = "poison", total = 3, every = 4 } },
		{ element = "life drain", damage = { 50, 150 }, chance = 15, radius = 4, effect = "red sound" },
		{ element = "death", damage = { 55, 170 }, chance = 5, range = 1, radius = 1, effect = "small clouds", aim = "target" },
		{ slows = { by = 0.3, lasts = 15 }, chance = 10, range = 7, effect = "red magic" },
	},

	armor = 25, defense = 25, mitigation = 1.75,
	defenses = {
		{ heals = { 120, 190 }, chance = 15, effect = "blue magic" },
	},
})
