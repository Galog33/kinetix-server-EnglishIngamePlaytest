monster("Heoni", {
	description = "Heoni",
	health = 900, experience = 515, speed = 150,
	outfit = { look = 239 },
	corpse = 11590,
	reward_boss = true,

	boss = { number = 671, rank = "bane" },

	retarget = { every = 2, chance = 10 },
	flees_below = 300,
	avoids = { "fire", "energy" },

	says = { "Shriiiek" },

	resists = { energy = 20, earth = 100, ice = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 50, attack = 40, over_time = { condition = "poison", total = 480, every = 4 } },
		-- poison
		{ over_time = { condition = "poison", total = { 20, 240 }, every = 2 }, chance = 15, length = 8, spread = 3, effect = "poison area" },
		{ drunk = 25, chance = 13, length = 8, spread = 3, effect = "white sound" },
	},

	armor = 25, defense = 18,
	defenses = {
		{ heals = { 76, 84 }, chance = 11, effect = "blue magic" },
		{ hastens = { by = 0.29, lasts = 5 }, chance = 10, effect = "red magic" },
	},
})
