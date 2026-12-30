monster("Ashmunrah", {
	description = "Ashmunrah",
	health = 5000, experience = 3100, speed = 215,
	outfit = { look = 91 },
	race = "undead",
	corpse = 6031,

	boss = { number = 91, rank = "bane" },

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 70, most_harmful = 30 },
	avoids = { "fire", "poison" },

	says = {
		"No mortal or undead will steal my secrets!",
		"Ahhhh all those long years.",
		"My traitorous son has thee.",
		"Come to me, my allys and underlings.",
		"I might be trapped but not without power",
		"Ages come, ages go. Ashmunrah remains.",
		"You will be history soon.",
	},

	loot = {
		{ "gold coin", chance = 93.9, count = 319 },
		{ "great mana potion", chance = 12 },
		{ "might ring", chance = 4.77 },
		{ "silver brooch", chance = 4.32 },
		{ "crown armor", chance = 0.449 },
		{ "holy scarab", chance = 0.4 },
		{ "mini mummy", chance = 0.168 },
		{ "hammer of wrath", chance = 0.112 },
	},

	resists = { physical = 10, energy = 20, earth = 25, fire = -5, ["life drain"] = 100, ice = 20, holy = -10, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1000 }, over_time = { condition = "poison", total = 55, every = 4 } },
		{ element = "life drain", damage = { 100, 700 }, every = 3, chance = 7, range = 1 },
		{ element = "earth", damage = { 100, 500 }, chance = 12, range = 7, effect = "poison area", missile = "poison" },
		{ element = "physical", damage = { 120, 750 }, every = 3, chance = 12, range = 7, effect = "death area", missile = "energy" },
		{ slows = { by = 0.65, lasts = 50 }, every = 3, chance = 25, range = 7, effect = "red magic" },
		{ element = "life drain", damage = { 50, 550 }, chance = 18, length = 8, spread = 3, effect = "yellow rings" },
	},

	armor = 25, defense = 30,
	defenses = {
		{ heals = { 200, 400 }, every = 1, chance = 20, effect = "blue magic" },
		{ invisible = 10, every = 1, chance = 7, effect = "blue magic" },
		{ becomes = { monster = "ancient scarab", lasts = 6 }, every = 1, chance = 3, effect = "blue magic" },
	},

	summons = {
		most = 4,
		{ "Ancient Scarab", every = 1, most = 2 },
		{ "Green Djinn", every = 1, most = 2 },
	},
})
