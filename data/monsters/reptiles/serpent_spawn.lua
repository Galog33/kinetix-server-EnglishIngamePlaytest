monster("Serpent Spawn", {
	health = 3000, experience = 3050, speed = 117,
	outfit = { look = 220 },
	race = "venom",
	corpse = 6061,

	bestiary = {
		number = 220, class = "reptile", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Deeper Banuta, Forbidden Islands: Talahu (Medusa Cave) and Kharos (at level -1), Razzachai, Deep below the Crystal Lakes in Foreigner Quarter, Cult's cave in the Magician Quarter, Medusa Tower.",
	},

	prefers = { nearest = 70, weakest = 30 },
	flees_below = 275, steady = 80,
	avoids = { "fire", "energy" },

	says = { "I bring you deathhhh, mortalssss", "Sssssouls for the one", "Tsssse one will risssse again" },
	shouts = { "HISSSS" },

	loot = {
		{ "gold coin", chance = 97.25, count = 239 },
		{ "green mushroom", chance = 18.2 },
		{ "snake skin", chance = 14.8 },
		{ "small sapphire", chance = 12 },
		{ 3052, chance = 6.25 }, -- life ring
		{ "power bolt", chance = 6.2 },
		{ 3051, chance = 5.94 }, -- energy ring
		{ "golden mug", chance = 2.87 },
		{ "mercenary sword", chance = 2.07 },
		{ "great mana potion", chance = 2 },
		{ "winged tail", chance = 0.96 },
		{ "snakebite rod", chance = 0.93 },
		{ "tower shield", chance = 0.92 },
		{ "life crystal", chance = 0.8 },
		{ "noble axe", chance = 0.75 },
		{ "strange helmet", chance = 0.67 },
		{ "warrior helmet", chance = 0.56 },
		{ 4831, chance = 0.55 }, -- old parchment
		{ "crown armor", chance = 0.51 },
		{ "charmer's tiara", chance = 0.18 },
		{ "royal helmet", chance = 0.14 },
		{ "swamplair armor", chance = 0.09 },
		{ "spellbook of mind control", chance = 0.09 },
	},

	resists = { energy = -10, earth = 100, fire = -10, ice = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 252 } },
		{ element = "earth", damage = { 80, 300 }, chance = 20, range = 7, missile = "poison" },
		{ becomes = { monster = "clay guardian", lasts = 3 }, chance = 1, range = 7, effect = "blue magic" },
		{ slows = { by = 0.85, lasts = 12 }, chance = 25, range = 7, radius = 4, effect = "green rings", missile = "poison", aim = "target" },
		{ element = "life drain", damage = { 200, 500 }, chance = 10, length = 8, spread = 3, effect = "red sound" },
		{ element = "earth", damage = { 200, 500 }, chance = 10, length = 8, spread = 3, effect = "poison area" },
	},

	armor = 35, defense = 35, mitigation = 1.65,
	defenses = {
		{ heals = { 250, 500 }, chance = 15, effect = "blue magic" },
		{ hastens = { by = 0.34, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
