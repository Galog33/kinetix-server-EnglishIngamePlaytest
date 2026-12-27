monster("Apocalypse", {
	description = "Apocalypse",
	health = 125000, experience = 30000, speed = 350,
	outfit = { look = 12, head = 38, body = 114, feet = 94 },
	race = "fire",
	corpse = 6068,
	reward_boss = true,

	retarget = { every = 5, chance = 40 },

	shouts = { "BOW TO THE POWER OF THE RUTHLESS SEVEN!", "DESTRUCTION!", "CHAOS!", "DEATH TO ALL!" },

	loot = {
		{ 3025, chance = 13.5 }, -- ancient amulet
		{ 3116, chance = 19 }, -- big bone
		{ "black pearl", chance = 15, count = 35 },
		{ "boots of haste", chance = 14 },
		{ 3076, chance = 22.5 }, -- crystal ball
		{ "crystal necklace", chance = 21.5 },
		{ 3007, chance = 15.5 }, -- crystal ring
		{ "demon shield", chance = 15.5 },
		{ "devil helmet", chance = 11 },
		{ "dragon hammer", chance = 34.5 },
		{ 3051, chance = 13.5 }, -- energy ring
		{ "fire axe", chance = 17 },
		{ "giant sword", chance = 12.5 },
		{ "platinum coin", chance = 69.9, count = 100 },
		{ "platinum coin", chance = 68.8, count = 100 },
		{ "crystal coin", chance = 47.7, count = 40 },
		{ "crystal coin", chance = 36.6, count = 15 },
		{ "gold ring", chance = 28 },
		{ "golden legs", chance = 15 },
		{ "giant ruby", chance = 31.5 },
		{ "giant sapphire", chance = 31.5 },
		{ "giant emerald", chance = 31.5 },
		{ "ice rapier", chance = 27.5 },
		{ "magic plate armor", chance = 13 },
		{ "mastermind shield", chance = 17.5 },
		{ "purple tome", chance = 12.6 },
		{ "ring of the sky", chance = 13.5 },
		{ "silver dagger", chance = 15.5 },
		{ "skull staff", chance = 25 },
		{ "talon", chance = 14, count = 27 },
		{ "teddy bear", chance = 10.5 },
		{ "thunder hammer", chance = 3.5 },
		{ 3002, chance = 5.1 }, -- voodoo doll
		{ "white pearl", chance = 12.5, count = 35 },
	},

	resists = { energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ice = 10, death = 1 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 230, attack = 210 },
		{ element = "death", damage = { 800, 1900 }, every = 1, chance = 8, radius = 9, effect = "death area" },
		{ slows = { by = 0.85, lasts = 60 }, every = 1, chance = 12, radius = 6, effect = "poison area" },
		{ every = 1, chance = 10, radius = 5, effect = "hit area" }, -- it only shows; the file of Canary says "strength"
		{ element = "fire", damage = { 300, 800 }, every = 3, chance = 13, range = 7, radius = 7, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "mana drain", damage = { 600, 700 }, every = 3, chance = 8, radius = 10, effect = "energy area" },
		{ element = "energy", damage = { 400, 800 }, chance = 9, length = 8, effect = "red magic" },
		-- poison
		{ over_time = { condition = "poison", total = { 800, 1000 }, every = 5 }, every = 5, chance = 18, effect = "poison hit" },
		{ element = "life drain", damage = { 600, 1200 }, chance = 6, radius = 14, effect = "green magic" },
	},

	armor = 188, defense = 145,
	defenses = {
		{ heals = { 1000, 3000 }, every = 1, chance = 15, effect = "blue magic" },
		{ hastens = { by = 0.48, lasts = 6 }, chance = 8, effect = "red magic" },
	},
})
