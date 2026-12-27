monster("Infernatil", {
	description = "Infernatil",
	health = 110000, experience = 30000, speed = 330,
	outfit = { look = 35 },
	race = "fire",
	corpse = 4097,
	reward_boss = true,

	retarget = { every = 2, chance = 15 },
	flees_below = 3000, steady = 95,

	says = { "Worship Zathroth pathetic mortal!", "Your soul will be mine!" },
	shouts = {
		"ASHES TO ASHES!",
		"YOU WILL ALL BURN!",
		"THE DAY OF RECKONING IS AT HAND!",
		"BOW TO THE POWER OF THE RUTHLESS SEVEN!",
	},

	loot = {
		{ 3025, chance = 3.5 }, -- ancient amulet
		{ 3116, chance = 9 }, -- big bone
		{ 3027, chance = 15, count = 15 }, -- black pearl
		{ 3041, chance = 1.5 }, -- blue gem
		{ 3079, chance = 4 }, -- boots of haste
		{ 3076, chance = 2.5 }, -- crystal ball
		{ 3008, chance = 1.5 }, -- crystal necklace
		{ 3007, chance = 5.5 }, -- crystal ring
		{ 3420, chance = 15.5 }, -- demon shield
		{ 3356, chance = 11 }, -- devil helmet
		{ 3275, chance = 20 }, -- double axe
		{ 3322, chance = 4.5 }, -- dragon hammer
		{ 3051, chance = 13.5 }, -- energy ring
		{ 3320, chance = 17 }, -- fire axe
		{ 3281, chance = 12.5 }, -- giant sword
		{ 3031, chance = 99.9, count = 100 }, -- gold coin
		{ 3031, chance = 88.8, count = 100 }, -- gold coin
		{ 3031, chance = 77.7, count = 100 }, -- gold coin
		{ 3031, chance = 66.6, count = 100 }, -- gold coin
		{ 3063, chance = 8 }, -- gold ring
		{ 3364, chance = 5 }, -- golden legs
		{ 2903, chance = 7.5 }, -- golden mug
		{ 3306, chance = 4.5 }, -- golden sickle
		{ 3038, chance = 1.5 }, -- green gem
		{ 3284, chance = 7.5 }, -- ice rapier
		{ 3061, chance = 1 }, -- life crystal
		{ 3046, chance = 11.5 }, -- magic light wand
		{ 3366, chance = 3 }, -- magic plate armor
		{ 3414, chance = 7.5 }, -- mastermind shield
		{ 3048, chance = 5 }, -- might ring
		{ 3062, chance = 4 }, -- mind stone
		{ 3070, chance = 3.5 }, -- moonlight rod
		{ 3060, chance = 12 }, -- orb
		{ 3055, chance = 4.5 }, -- platinum amulet
		{ 3084, chance = 4.5 }, -- protection amulet
		{ 2848, chance = 2.6 }, -- purple tome
		{ 3098, chance = 13 }, -- ring of healing
		{ 3006, chance = 3.5 }, -- ring of the sky
		{ 3054, chance = 13 }, -- silver amulet
		{ 3290, chance = 15.5 }, -- silver dagger
		{ 3324, chance = 5 }, -- skull staff
		{ 3033, chance = 13.5, count = 20 }, -- small amethyst
		{ 3028, chance = 9.5, count = 5 }, -- small diamond
		{ 3032, chance = 15.5, count = 10 }, -- small emerald
		{ 3029, chance = 13.5, count = 10 }, -- small sapphire
		{ 3066, chance = 3.5 }, -- snakebite rod
		{ 3049, chance = 9.5 }, -- stealth ring
		{ 3081, chance = 4 }, -- stone skin amulet
		{ 3058, chance = 2.5 }, -- strange symbol
		{ 3034, chance = 14, count = 7 }, -- talon
		{ 2993, chance = 14.5 }, -- teddy bear
		{ 3309, chance = 13.5 }, -- thunder hammer
		{ 3265, chance = 20 }, -- two handed sword
		{ 3069, chance = 3.5 }, -- necrotic rod
		{ 3002, chance = 0.1 }, -- voodoo doll
		{ 3072, chance = 2.5 }, -- wand of decay
		{ 3026, chance = 12.5, count = 15 }, -- white pearl
	},

	resists = { energy = 100, earth = 100, fire = 100, holy = -5, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 210, attack = 260 },
		-- fire
		{ over_time = { condition = "fire", total = { 800, 1200 }, every = 1 }, every = 1, chance = 7, range = 2, effect = "blocked hit", missile = "fire" },
		{ element = "physical", damage = { 250, 750 }, every = 1, chance = 7, radius = 6, effect = "explosion hit" },
		{ element = "fire", damage = { 200, 500 }, every = 1, chance = 50, radius = 5, effect = "blocked hit" },
		{ leaves = "fire field", every = 1, chance = 4, radius = 8, effect = "explosion hit" },
		{ element = "fire", damage = { 350, 850 }, every = 1, chance = 34, range = 7, radius = 7, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "fire", damage = { 500, 1000 }, every = 1, chance = 13, length = 8, spread = 3, effect = "explosion hit" },
		{ element = "fire", damage = { 300, 1500 }, every = 1, chance = 10, length = 8, spread = 3, effect = "fire area" },
	},

	armor = 165, defense = 150,
	defenses = {
		{ heals = { 5000, 10000 }, every = 1, chance = 15, effect = "blue magic" },
		{ heals = { 2000, 3000 }, every = 1, chance = 25, effect = "blue magic" },
		{ hastens = { by = 1.8, lasts = 4 }, every = 1, chance = 10, effect = "red magic" },
	},

	summons = {
		most = 4,
		{ "hellfire fighter", every = 1, chance = 8, most = 3 },
	},
})
