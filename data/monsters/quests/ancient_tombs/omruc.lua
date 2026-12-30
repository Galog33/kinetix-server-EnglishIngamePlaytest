monster("Omruc", {
	description = "Omruc",
	health = 4300, experience = 2950, speed = 185,
	outfit = { look = 90 },
	race = "undead",
	corpse = 6025,

	boss = { number = 90, rank = "bane" },

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 70, weakest = 10, most_harmful = 20 },
	distance = 4,
	avoids = { "fire", "energy", "poison" },

	says = {
		"Now chhhou shhhee me ... Now chhhou don't.",
		"Chhhhou are marked ashhh my prey.",
		"Catchhhh me if chhhou can.",
		"Die!",
		"Psssst, I am over chhhere.",
	},

	loot = {
		{ "crystal arrow" },
		{ "red apple", chance = 82.3, count = 2 },
		{ "gold coin", chance = 50, count = 90 },
		{ "gold coin", chance = 50, count = 70 },
		{ "arrow", chance = 10, count = 21 },
		{ "poison arrow", chance = 10, count = 20 },
		{ 3449, chance = 10, count = 15 }, -- burst arrow
		{ "power bolt", chance = 10, count = 3 },
		{ "onyx arrow", chance = 10, count = 2 },
		{ "small diamond", chance = 7, count = 3 },
		{ "great health potion", chance = 7 },
		{ "yellow gem", chance = 5 },
		{ 3049, chance = 5 }, -- stealth ring
		{ "boots of haste", chance = 1.5 },
		{ "mini mummy", chance = 1.14 },
	},

	resists = { death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 120 }, over_time = { condition = "poison", total = 65, every = 4 } },
		{ element = "life drain", damage = { 100, 250 }, every = 5, chance = 20, range = 1 },
		{ element = "earth", damage = { 200, 500 }, chance = 20, missile = "poison arrow" },
		{ element = "fire", damage = { 120, 450 }, every = 1, chance = 20, range = 3, effect = "explosion", missile = "burst arrow" },
		{ "melee", damage = { 150, 500 }, every = 3, chance = 20 },
		{ slows = { by = 0.9, lasts = 50 }, every = 1, chance = 25, range = 7, effect = "red magic" },
	},

	armor = 20, defense = 35,
	defenses = {
		{ heals = { 100, 200 }, every = 1, chance = 17, effect = "blue magic" },
		{ invisible = 10, chance = 14, effect = "blue magic" },
	},

	summons = {
		most = 4,
		{ "Stalker" },
	},
})
