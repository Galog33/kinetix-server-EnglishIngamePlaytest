monster("Morgaroth", {
	description = "Morgaroth",
	health = 55000, experience = 15000, speed = 305,
	outfit = { look = 12, head = 2, body = 94, legs = 78, feet = 79 },
	race = "fire",
	corpse = 6068,
	reward_boss = true,

	boss = { number = 229, rank = "nemesis" },

	retarget = { every = 10, chance = 20 },
	flees_below = 100, steady = 98,

	shouts = {
		"I AM MORGAROTH, LORD OF THE TRIANGLE... AND YOU ARE LOST!",
		"MY SEED IS FEAR AND MY HARVEST ARE YOUR SOULS!",
		"ZATHROTH! LOOK AT THE DESTRUCTION I AM CAUSING IN YOUR NAME!",
		"THE TRIANGLE OF TERROR WILL RISE!",
	},

	loot = {
		{ "platinum coin", chance = 95, count = 74 },
		{ "demonic essence", chance = 95, count = 5 },
		{ "green gem", chance = 50 },
		{ "gold coin", chance = 49, count = 295 },
		{ "great mana potion", chance = 45 },
		{ "small amethyst", chance = 36, count = 18 },
		{ 8024, chance = 36 }, -- devileye
		{ "small emerald", chance = 27, count = 7 },
		{ "small sapphire", chance = 27, count = 9 },
		{ "red tome", chance = 27 },
		{ "ultimate health potion", chance = 27 },
		{ 8025, chance = 25 }, -- ironworker
		{ "talon", chance = 22, count = 7 },
		{ "demon horn", chance = 22, count = 2 },
		{ 6299, chance = 22 }, -- death ring
		{ 3098, chance = 22 }, -- ring of healing
		{ "chain bolter", chance = 22 },
		{ "dark lord's cape", chance = 22 },
		{ "double axe", chance = 18 },
		{ "great spirit potion", chance = 18 },
		{ "magic plate armor", chance = 18 },
		{ "might ring", chance = 18 },
		{ "mind stone", chance = 18 },
		{ 3049, chance = 18 }, -- stealth ring
		{ "fireborn giant armor", chance = 18 },
		{ "royal crossbow", chance = 18 },
		{ "teddy bear", chance = 18 },
		{ "infernal bolt", chance = 14, count = 100 },
		{ "white pearl", chance = 13, count = 11 },
		{ "black pearl", chance = 13, count = 13 },
		{ "assassin star", chance = 13, count = 35 },
		{ "demonbone", chance = 13 },
		{ "golden mug", chance = 13 },
		{ "Morgaroth's heart", chance = 13 },
		{ "obsidian truncheon", chance = 13 },
		{ 8101, chance = 13 }, -- stomper
		{ "silver dagger", chance = 11 }, -- ASSUMED(15.40): the chance
		{ 3076, chance = 10.5 }, -- crystal ball
		{ "blue gem", chance = 9 },
		{ "gold ring", chance = 9 },
		{ "demon shield", chance = 9 },
		{ 3051, chance = 9 }, -- energy ring
		{ "giant sword", chance = 9 },
		{ "golden legs", chance = 9 },
		{ "life crystal", chance = 9 },
		{ 3046, chance = 9 }, -- magic light wand
		{ "orb", chance = 9 },
		{ "strange symbol", chance = 9 },
		{ "steel boots", chance = 9 },
		{ "thunder hammer", chance = 9 },
		{ "magma legs", chance = 7.02 },
		{ "onyx flail", chance = 7.02 },
		{ "magma coat", chance = 7.02 },
		{ "devil helmet", chance = 7.02 },
		{ "skull staff", chance = 4.8 }, -- ASSUMED(15.40): the chance
		{ "small diamond", chance = 4.5, count = 5 },
		{ 3007, chance = 4.5 }, -- crystal ring
		{ "fire axe", chance = 4.5 },
		{ "great health potion", chance = 4.5 },
		{ "mastermind shield", chance = 4.5 },
		{ "dragon robe", chance = 4.5 },
		{ "molten plate", chance = 4.5 },
		{ "gold ingot", chance = 3.51 },
		{ "moonlight rod", chance = 3.5 }, -- ASSUMED(15.40): the chance
		{ 3025, chance = 3.5 }, -- ancient amulet. ASSUMED(15.40): the chance
		{ "two handed sword", chance = 3.1 }, -- ASSUMED(15.40): the chance
		{ "purple tome", chance = 2.6 }, -- ASSUMED(15.40): the chance
		{ "necrotic rod", chance = 2.5 }, -- ASSUMED(15.40): the chance
		{ "ice rapier", chance = 2.4 }, -- ASSUMED(15.40): the chance
		{ "stone skin amulet", chance = 2.3 }, -- ASSUMED(15.40): the chance
		{ "silver amulet", chance = 2.2 }, -- ASSUMED(15.40): the chance
		{ "ring of the sky", chance = 2.04 },
		{ "boots of haste", chance = 1.5 }, -- ASSUMED(15.40): the chance
		{ "platinum amulet", chance = 0.85 }, -- ASSUMED(15.40): the chance
		{ "great shield", chance = 0.5 },
	},

	resists = { physical = 50, energy = 80, earth = 100, fire = 100, ice = -5, holy = -5, death = 80 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 2250 } },
		{ element = "fire", damage = { 500, 1210 }, every = 3, chance = 35, range = 7, radius = 7, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "physical", damage = { 0, 580 }, every = 1.8, chance = 40, range = 7, radius = 5, effect = "hit area" },
		{ element = "energy", damage = { 300, 1450 }, every = 3, chance = 30, length = 8, spread = 3, effect = "energy hit" },
		{ element = "physical", damage = { 200, 480 }, every = 2.5, chance = 20, range = 7, radius = 5, effect = "green magic" },
		{ element = "physical", damage = { 250, 500 }, chance = 15, range = 7, radius = 13, effect = "red sound" },
		{ element = "physical", damage = { 200, 450 }, chance = 20, radius = 14, effect = "energy loss" },
		{ element = "physical", damage = { 100, 200 }, every = 3, chance = 15, range = 7, radius = 3, effect = "blue magic" },
		{ slows = { by = 0.4, lasts = 20 }, chance = 15, range = 7, effect = "red sound" },
		{ element = "mana drain", damage = { 70, 320 }, chance = 15, radius = 3, effect = "hit area", aim = "target" },
		{ "dark torturer skill reducer", chance = 5 },
	},

	armor = 130, defense = 65,
	defenses = {
		{ heals = { 800, 1100 }, every = 3, chance = 35, effect = "blue magic" },
		{ heals = { 3800, 4000 }, every = 9, chance = 15, effect = "blue magic" },
		{ hastens = { by = 0.47, lasts = 6 }, every = 4, chance = 80, effect = "red magic" },
	},

	summons = {
		most = 6,
		{ "Demon", every = 4, chance = 33 },
	},
})
