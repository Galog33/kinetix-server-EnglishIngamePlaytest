monster("Memory of a Banshee", {
	health = 3600, experience = 1430, speed = 110,
	outfit = { look = 78 },
	race = "undead",
	corpse = 6019,

	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },
	flees_below = 500,

	loot = {
		{ "candlestick", chance = 70 },
		{ "silver amulet", chance = 8.7 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 }, over_time = { condition = "poison", total = 3, every = 4 } },
		{ element = "life drain", damage = { 50, 150 }, chance = 15, radius = 4, effect = "red sound" },
		{ element = "death", damage = { 55, 170 }, chance = 5, range = 1, radius = 1, effect = "small clouds", aim = "target" },
		{ slows = { by = 0.3, lasts = 15 }, chance = 10, range = 7, effect = "red magic" },
	},

	armor = 25, defense = 25, mitigation = 1.1,
	defenses = {
		{ heals = { 120, 190 }, chance = 15, effect = "blue magic" },
	},
})
