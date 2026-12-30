monster("Vashresamun", {
	description = "Vashresamun",
	health = 4000, experience = 2950, speed = 170,
	outfit = { look = 85 },
	race = "undead",
	corpse = 6025,

	boss = { number = 85, rank = "bane" },

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },
	avoids = { "fire", "energy", "poison" },

	says = {
		"Come my maidens, we have visitors!",
		"Are you enjoying my music?",
		"If music is the food of death, drop dead.",
		"Chakka Chakka!",
		"Heheheheee!",
	},

	loot = {
		{ "blue note" },
		{ "gold coin", chance = 50, count = 90 },
		{ "gold coin", chance = 50, count = 80 },
		{ "gold coin", chance = 50, count = 65 },
		{ "great mana potion", chance = 8.23 },
		{ 2950, chance = 7 }, -- lute
		{ "white pearl", chance = 7 },
		{ "blue robe", chance = 2.5 },
		{ 2953, chance = 1.5 }, -- panpipes
		{ 3007, chance = 1.5 }, -- crystal ring
		{ "crystal mace", chance = 0.5 },
		{ "ancient tiara", chance = 0.3 },
		{ "mini mummy", chance = 0.146 },
	},

	resists = { energy = 20, fire = 20, ice = 20, death = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 }, over_time = { condition = "poison", total = 65, every = 4 } },
		{ element = "life drain", damage = { 200, 750 }, chance = 30, radius = 5, effect = "purple sound" },
	},

	armor = 20, defense = 35,
	defenses = {
		{ heals = { 60, 450 }, every = 1, chance = 20, effect = "blue magic" },
		{ hastens = { by = 0.35, lasts = 30 }, every = 1, chance = 12, range = 7, effect = "red magic" },
	},

	summons = {
		most = 2,
		{ "Banshee", chance = 20 },
	},
})
