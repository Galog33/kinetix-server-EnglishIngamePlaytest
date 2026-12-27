monster("Dipthrah", {
	description = "Dipthrah",
	health = 4200, experience = 2900, speed = 240,
	outfit = { look = 87 },
	race = "undead",
	corpse = 6031,

	boss = { number = 87, rank = "bane" },

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 70, most_harmful = 30 },
	avoids = { "fire", "energy", "poison" },

	says = {
		"You can't escape death forever",
		"Come closer to learn the final lesson",
		"Undeath will shatter my shackles.",
		"You don't need this magic anymore.",
	},

	loot = {
		{ "small sapphire", chance = 7, count = 3 },
		{ "gold coin", chance = 50, count = 80 },
		{ "gold coin", chance = 50, count = 80 },
		{ "blue gem", chance = 1.5 },
		{ 3051, chance = 7 }, -- energy ring
		{ "mind stone", chance = 1.5 },
		{ "ankh", chance = 0.5 },
		{ "ornamented ankh" },
		{ "skull staff", chance = 0.5 },
		{ "pharaoh sword", chance = 0.3 },
		{ "great mana potion", chance = 7 },
	},

	resists = { physical = 100, ice = 30, death = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 }, over_time = { condition = "poison", total = 65, every = 4 } },
		{ element = "life drain", damage = { 100, 800 }, every = 4, chance = 20, range = 1 },
		{ element = "mana drain", damage = { 100, 500 }, chance = 15, range = 7, effect = "red magic" },
		{ slows = { by = 0.65, lasts = 50 }, every = 1, chance = 15, range = 7, effect = "red magic" },
		{ drunk = 10, every = 1, chance = 12, radius = 7, effect = "energy loss" },
		{ "melee", damage = { 50, 600 }, every = 3, chance = 34 },
	},

	armor = 25, defense = 25,
	defenses = {
		{ heals = { 100, 200 }, every = 1, chance = 25, effect = "blue magic" },
	},

	summons = {
		most = 4,
		{ "Priestess", chance = 15 },
	},
})
