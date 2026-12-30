monster("Orshabaal", {
	description = "Orshabaal",
	health = 22500, experience = 10000, speed = 270,
	outfit = { look = 201 },
	race = "fire",
	corpse = 5995,
	reward_boss = true,

	boss = { number = 201, rank = "nemesis" },

	retarget = { every = 2, chance = 10 },
	flees_below = 2500, steady = 95,
	avoids = { "poison" },

	says = { "Be prepared for the day my masters will come for you!" },
	shouts = {
		"PRAISED BE MY MASTERS, THE RUTHLESS SEVEN!",
		"YOU ARE DOOMED!",
		"ORSHABAAL IS BACK!",
		"SOULS FOR ORSHABAAL!",
	},

	loot = {
		{ "platinum coin", count = 69 },
		{ "demonic essence" },
		{ "gold coin", chance = 54.5, count = 280 },
		{ "demon horn", chance = 50 },
		{ 6299, chance = 50 }, -- death ring
		{ "white pearl", chance = 33.333, count = 15 },
		{ "small sapphire", chance = 33.333, count = 8 },
		{ 3098, chance = 33.333 }, -- ring of healing
		{ "devil helmet", chance = 33.333 },
		{ "great mana potion", chance = 33.333 },
		{ "ultimate health potion", chance = 33.333 },
		{ "black pearl", chance = 25, count = 8 },
		{ "small emerald", chance = 25, count = 7 },
		{ "giant sword", chance = 25 },
		{ "demon shield", chance = 25 },
		{ "purple tome", chance = 20 },
		{ "crystal necklace", chance = 20 },
		{ "small diamond", chance = 20, count = 5 },
		{ "small amethyst", chance = 20, count = 17 },
		{ "talon", chance = 20, count = 3 },
		{ "blue gem", chance = 20 },
		{ "silver amulet", chance = 20 },
		{ "strange symbol", chance = 20 },
		{ "mind stone", chance = 20 },
		{ "protection amulet", chance = 20 },
		{ "great health potion", chance = 20 },
		{ 3076, chance = 17.5 }, -- crystal ball
		{ "double axe", chance = 17.5 },
		{ "onyx arrow", chance = 15 },
		{ "teddy bear", chance = 14 }, -- ASSUMED(15.40): the chance
		{ 3007, chance = 12.5 }, -- crystal ring
		{ "golden mug", chance = 12.5 },
		{ "platinum amulet", chance = 12.5 },
		{ "life crystal", chance = 12.5 },
		{ "boots of haste", chance = 12.5 },
		{ "two handed sword", chance = 12.5 },
		{ "fire axe", chance = 12.5 },
		{ "golden legs", chance = 12.5 },
		{ "assassin star", chance = 12.5, count = 42 },
		{ "great spirit potion", chance = 12.5 },
		{ 3025, chance = 12.1 }, -- ancient amulet
		{ 3049, chance = 12.1 }, -- stealth ring
		{ "green gem", chance = 6.666 },
		{ 3046, chance = 6.666 }, -- magic light wand
		{ "might ring", chance = 6.666 },
		{ "orb", chance = 6.666 },
		{ "silver dagger", chance = 6.666 },
		{ "golden sickle", chance = 6.666 },
		{ "dragon hammer", chance = 6.666 },
		{ "magic plate armor", chance = 6.666 },
		{ "mastermind shield", chance = 6.666 },
		{ "Orshabaal's brain", chance = 6.666 },
		{ "thunder hammer", chance = 6.666 },
		{ "gold ingot", chance = 6.666 },
		{ "stone skin amulet", chance = 6.06 },
		{ 3051, chance = 6.06 }, -- energy ring
		{ "snakebite rod", chance = 5 }, -- ASSUMED(15.40): the chance
		{ "skull staff", chance = 5 },
		{ "ice rapier", chance = 5 },
		{ "gold ring", chance = 5 },
		{ "ring of the sky", chance = 3.5 }, -- ASSUMED(15.40): the chance
		{ "necrotic rod", chance = 2.5 }, -- ASSUMED(15.40): the chance
		{ "wand of decay", chance = 1.5 }, -- ASSUMED(15.40): the chance
		{ 3002, chance = 0.1 }, -- voodoo doll. ASSUMED(15.40): the chance
	},

	resists = { physical = 20, energy = 80, earth = 100, fire = 100, ["life drain"] = 100, ice = -1, holy = -1, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1990 } },
		{ element = "mana drain", damage = { 300, 600 }, every = 1, chance = 13, range = 7 },
		{ element = "mana drain", damage = { 150, 350 }, every = 1, chance = 6, radius = 5, effect = "poison area" },
		{ every = 1, chance = 6, radius = 5, effect = "hit area" },
		{ element = "fire", damage = { 310, 600 }, every = 1, chance = 34, range = 7, radius = 7, effect = "fire area", missile = "fire", aim = "target" },
		{ leaves = "fire field", every = 1, chance = 10, range = 7, radius = 4, missile = "fire", aim = "target" },
		{ element = "energy", damage = { 500, 850 }, every = 1, chance = 15, length = 8, spread = 3, effect = "energy hit" },
	},

	armor = 90, defense = 111,
	defenses = {
		{ heals = { 1500, 2500 }, every = 1, chance = 9, effect = "blue magic" },
		{ heals = { 600, 1000 }, every = 1, chance = 17, effect = "blue magic" },
		{ hastens = { by = 1.901, lasts = 7 }, every = 1, chance = 5, effect = "red magic" },
	},

	summons = {
		most = 4,
		{ "demon", every = 1, chance = 10 },
	},
})
