monster("Memory of a Golem", {
	health = 3660, experience = 1620, speed = 130,
	outfit = { look = 600 },
	race = "venom",
	corpse = 20972,

	retarget = { every = 5, chance = 8 },

	loot = {
		{ "gold coin", count = 160 },
		{ "great mana potion", chance = 18.83, count = 2 },
		{ "bronze gear wheel", chance = 12.7 },
		{ "small emerald", chance = 7.43, count = 2 },
		{ "small topaz", chance = 7, count = 2 },
		{ 37531, chance = 5.155 }, -- candy floss
		{ "heat core", chance = 5.155 },
		{ "ultimate health potion", chance = 4.76 },
		{ "special fx box", chance = 1.5 },
		{ "yellow gem", chance = 1.39 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 60, attack = 50 },
		{ "melee", skill = 86, attack = 100, chance = 2 },
		{ element = "energy", damage = { 50, 150 }, chance = 25, range = 7, missile = "energy" },
		{ "war golem skill reducer", chance = 16 },
	},

	armor = 40, defense = 45, mitigation = 2.23,
	defenses = {
		{ hastens = { by = 0.404, lasts = 4 }, chance = 13, effect = "red magic" },
		{ heals = { 200, 250 }, chance = 20, effect = "blue magic" },
	},
})
