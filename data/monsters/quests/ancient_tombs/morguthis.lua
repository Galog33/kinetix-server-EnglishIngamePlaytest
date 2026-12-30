monster("Morguthis", {
	description = "Morguthis",
	health = 4800, experience = 3000, speed = 295,
	outfit = { look = 84 },
	race = "undead",
	corpse = 6025,

	boss = { number = 84, rank = "bane" },

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },
	avoids = { "fire", "energy", "poison" },

	says = {
		"Vengeance!",
		"You will make a fine trophy.",
		"Come and fight me, cowards!",
		"I am the supreme warrior!",
		"Let me hear the music of battle.",
		"Another one to bite the dust!",
	},

	loot = {
		{ "sword hilt" },
		{ "gold coin", chance = 50, count = 80 },
		{ "gold coin", chance = 50, count = 73 },
		{ "assassin star", chance = 9.81, count = 3 },
		{ "great health potion", chance = 9.55 },
		{ "black pearl", chance = 7 },
		{ "stone skin amulet", chance = 7 },
		{ "knight axe", chance = 7 },
		{ 3019, chance = 0.5 }, -- demonbone amulet
		{ "steel boots", chance = 0.5 },
		{ "ravager's axe", chance = 0.3 },
		{ "mini mummy", chance = 0.133 },
	},

	resists = { energy = 52, earth = -15, fire = 60, ice = 62, holy = -22, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1000 }, over_time = { condition = "poison", total = 65, every = 4 } },
		{ element = "life drain", damage = { 55, 550 }, every = 3, chance = 7, range = 1 },
		{ slows = { by = 0.65, lasts = 50 }, every = 1, chance = 25, range = 7, effect = "red magic" },
		{ element = "physical", damage = { 40, 400 }, every = 1, chance = 20, radius = 3, effect = "hit area" },
		{ element = "physical", damage = { 50, 500 }, every = 3, chance = 7, radius = 3, effect = "death area" },
	},

	armor = 35, defense = 25,
	defenses = {
		{ heals = { 200, 300 }, every = 1, chance = 13, effect = "blue magic" },
		{ hastens = { by = 1.201, lasts = 5 }, every = 1, chance = 7, effect = "red magic" },
		{ invisible = 10, chance = 10, effect = "blue magic" },
	},

	summons = {
		most = 3,
		{ "Hero" },
	},
})
