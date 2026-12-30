monster("Thalas", {
	description = "Thalas",
	health = 4100, experience = 2950, speed = 210,
	outfit = { look = 89 },
	race = "undead",
	corpse = 6025,

	boss = { number = 89, rank = "bane" },

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },
	avoids = { "fire", "energy", "poison" },

	says = { "You will become a feast for my maggots!" },

	loot = {
		{ "cobrafang dagger" },
		{ "gold coin", chance = 50, count = 80 },
		{ "gold coin", chance = 50, count = 80 },
		{ "poison dagger", chance = 20.9 },
		{ "great health potion", chance = 8 },
		{ "small emerald", chance = 7, count = 3 },
		{ 3053, chance = 7 }, -- time ring
		{ 3049, chance = 1.5 }, -- stealth ring
		{ "green gem", chance = 0.5 },
		{ "serpent sword", chance = 0.5 },
		{ "djinn blade", chance = 0.2 },
		{ "mini mummy", chance = 0.01 }, -- ASSUMED(15.40): the chance
	},

	resists = { earth = 100, fire = -23 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 900 } },
		{ element = "earth", damage = { 150, 650 }, chance = 25, range = 7, effect = "poison area", missile = "poison" },
		{ "melee", damage = { 150, 650 }, every = 3, chance = 20 },
		{ slows = { by = 0.8, lasts = 20 }, every = 1, chance = 6, range = 7, effect = "red magic" },
		-- poison
		{ over_time = { condition = "poison", total = { 34, 35 }, every = 1 }, every = 1, chance = 15, radius = 5, effect = "poison area" },
		{ element = "earth", damage = { 55, 550 }, every = 3, chance = 17, length = 8, spread = 3, effect = "poison area" },
	},

	armor = 20, defense = 30,
	defenses = {
		{ heals = { 150, 450 }, every = 1, chance = 20, effect = "blue magic" },
	},

	summons = {
		most = 8,
		{ "Slime" },
	},
})
