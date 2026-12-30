monster("Spirit Overlord", {
	description = "Spirit Overlord",
	health = 4000, experience = 2800, speed = 165,
	outfit = { look = 1840, addons = 3 },
	race = "undead",
	corpse = 8105,
	reward_boss = true, pushes_creatures = false,

	retarget = { every = 20, chance = 30 },
	flees_below = 1, steady = 80,

	loot = {
		{ "reality splinter" }, -- ASSUMED(15.40): the chance
		{ "gold coin", chance = 44, count = 120 },
		{ "platinum coin", chance = 29, count = 3 },
		{ "holy ash", chance = 10.8 },
		{ "great spirit potion", chance = 8.75, count = 2 },
		{ "moonlight rod", chance = 8.3 },
		{ "spirited soil", chance = 7 },
		{ "holy orchid", chance = 6 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "earth", damage = { 0, 800 }, every = 1, chance = 10, length = 7, effect = "stones" },
		{ element = "earth", damage = { 0, 490 }, every = 1, chance = 9, radius = 6, effect = "big plants" },
		{ slows = { by = 0.75, lasts = 4 }, chance = 20, range = 7, effect = "red magic" },
	},

	armor = 30, defense = 30,
})
