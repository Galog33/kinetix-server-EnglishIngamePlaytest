monster("Memory of a Shaper", {
	health = 3710, experience = 1750, speed = 140,
	outfit = { look = 932, head = 68, feet = 94 },
	corpse = 25068,
	pushes_creatures = false,

	retarget = false,
	flees_below = 15,

	loot = {
		{ "gold coin", chance = 30, count = 171 },
		{ "platinum coin", chance = 22, count = 2 },
		{ "vortex bolt", chance = 15, count = 3 },
		{ "cave turnip", chance = 14.5 },
		{ "meat", chance = 12 },
		{ "gemmed figurine", chance = 7 },
		{ "great health potion", chance = 7 },
		{ "brown mushroom", chance = 7 },
		{ "small ruby", chance = 7, count = 2 },
		{ "orichalcum pearl", chance = 4.26 },
		{ "onyx chip", chance = 2.13 },
		{ "wand of cosmic energy", chance = 1.28 },
		{ "platinum amulet", chance = 1.28 },
		{ "special fx box", chance = 1.16 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "physical", damage = { 50, 100 }, chance = 10, range = 7, effect = "energy hit", missile = "energy" },
		{ element = "life drain", damage = { 0, 100 }, chance = 35, length = 5, effect = "red magic" },
		{ element = "mana drain", damage = { 50, 100 }, chance = 10, radius = 7, effect = "blue magic" },
		{ slows = { by = 0.44, lasts = 7 }, chance = 9, effect = "giant ice" },
	},

	armor = 25, defense = 25, mitigation = 2.07,
	defenses = {
		{ heals = { 400, 500 }, chance = 15, effect = "blue magic" },
	},
})
