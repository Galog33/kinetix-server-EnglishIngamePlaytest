monster("Ghazbaran", {
	description = "Ghazbaran",
	health = 77000, experience = 15000, speed = 200,
	outfit = { look = 12, body = 85, legs = 78, feet = 94 },
	race = "undead",
	corpse = 6068,
	reward_boss = true,

	boss = { number = 312, rank = "nemesis" },

	retarget = { every = 10, chance = 20 },
	flees_below = 3500, steady = 98,

	shouts = {
		"COME AND GIVE ME SOME AMUSEMENT",
		"IS THAT THE BEST YOU HAVE TO OFFER, TIBIANS?",
		"I AM GHAZBARAN OF THE TRIANGLE... AND I AM HERE TO CHALLENGE YOU ALL.",
		"FLAWLESS VICTORY!",
	},

	loot = {
		{ "platinum coin", count = 69 },
		{ "demonic essence" },
		{ "gold coin", chance = 36.8, count = 200 },
		{ "demon horn", chance = 33.333, count = 2 },
		{ "crystal coin", chance = 31, count = 2 }, -- ASSUMED(15.40): the chance
		{ "white pearl", chance = 25, count = 15 },
		{ "small diamond", chance = 25, count = 5 },
		{ "small sapphire", chance = 25, count = 10 },
		{ "small emerald", chance = 25, count = 10 },
		{ "small amethyst", chance = 25, count = 17 },
		{ 6299, chance = 25 }, -- death ring
		{ "great spirit potion", chance = 25 },
		{ "ultimate health potion", chance = 25 },
		{ "spellscroll of prophecies", chance = 25 },
		{ 3051, chance = 20 }, -- energy ring
		{ "blue tome", chance = 20 },
		{ "green gem", chance = 20 },
		{ "mind stone", chance = 20 },
		{ "gold ring", chance = 20 },
		{ 3098, chance = 20 }, -- ring of healing
		{ "great mana potion", chance = 20 },
		{ "great health potion", chance = 20 },
		{ "spellbook of warding", chance = 20 },
		{ "spellbook of dark mysteries", chance = 20 },
		{ 7364, chance = 18.4, count = 85 }, -- sniper arrow
		{ "flash arrow", chance = 17.8, count = 74 },
		{ "golden mug", chance = 17.8 },
		{ "onyx arrow", chance = 17.8, count = 82 },
		{ "havoc blade", chance = 16.666 },
		{ "oceanborn leviathan armor", chance = 16.666 },
		{ "spellbook of lost souls", chance = 16.666 },
		{ "shiver arrow", chance = 15.6, count = 46 },
		{ "berserk potion", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "blue gem", chance = 14.285 },
		{ "ruthless axe", chance = 14.285 },
		{ "ravenwing", chance = 14.285 },
		{ "orb", chance = 13.2 },
		{ 3076, chance = 13.2 }, -- crystal ball
		{ "teddy bear", chance = 12.5 },
		{ "talon", chance = 12.5, count = 7 },
		{ "might ring", chance = 12.5 },
		{ 3049, chance = 12.5 }, -- stealth ring
		{ "life crystal", chance = 12.5 },
		{ "demon shield", chance = 12.5 },
		{ "assassin star", chance = 12.5, count = 44 },
		{ "black pearl", chance = 11.111, count = 14 },
		{ "strange symbol", chance = 11.111 },
		{ "twin axe", chance = 11.111 },
		{ "spellbook of mind control", chance = 11.111 },
		{ "bonebreaker", chance = 10.5 },
		{ "glorious axe", chance = 8.89 },
		{ 3007, chance = 8.333 }, -- crystal ring
		{ "golden armor", chance = 8.333 },
		{ "magic plate armor", chance = 8.333 },
		{ "golden boots", chance = 8.333 },
		{ "glacier kilt", chance = 8.333 },
		{ "frozen plate", chance = 8.333 },
		{ "ghazbaran oyoroi", chance = 8.333 },
		{ 3046, chance = 7.89 }, -- magic light wand
		{ "strong health potion", chance = 6.8 }, -- ASSUMED(15.40): the chance
		{ "crystalline armor", chance = 6.67 },
		{ "gold ingot", chance = 6.67 },
		{ "double axe", chance = 6.4 }, -- ASSUMED(15.40): the chance
		{ "big bone", chance = 5.3 }, -- ASSUMED(15.40): the chance
		{ "ring of the sky", chance = 5.26 },
		{ "skull staff", chance = 4.8 }, -- ASSUMED(15.40): the chance
		{ 3025, chance = 3.5 }, -- ancient amulet. ASSUMED(15.40): the chance
		{ "golden legs", chance = 2.63 },
		{ "protection amulet", chance = 2.3 }, -- ASSUMED(15.40): the chance
		{ "silver amulet", chance = 2.2 }, -- ASSUMED(15.40): the chance
		{ "giant sword", chance = 2 }, -- ASSUMED(15.40): the chance
		{ "demonbone", chance = 1.2 }, -- ASSUMED(15.40): the chance
		{ "mastermind shield", chance = 1.2 }, -- ASSUMED(15.40): the chance
		{ "platinum amulet", chance = 0.85 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 30, earth = 100, fire = 100, ice = 100, holy = -5, death = 1 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 2191 } },
		{ element = "physical", damage = { 250, 500 }, chance = 40, range = 7, radius = 6, effect = "hit area" },
		{ element = "physical", damage = { 120, 500 }, every = 3, chance = 34, range = 7, radius = 1, missile = "whirling sword", aim = "target" },
		{ element = "energy", damage = { 100, 800 }, every = 4, chance = 30, length = 8, effect = "death area" },
		{ element = "physical", damage = { 200, 480 }, every = 3, chance = 20, range = 14, radius = 5, effect = "poff" },
		{ element = "physical", damage = { 100, 650 }, every = 4, chance = 15, range = 7, radius = 13, effect = "blocked hit" },
		{ element = "physical", damage = { 200, 600 }, every = 4, chance = 18, radius = 14, effect = "energy loss" },
		{ element = "physical", damage = { 200, 750 }, every = 3, chance = 15, range = 7, radius = 4, effect = "energy area" },
	},

	armor = 55, defense = 65,
	defenses = {
		{ heals = { 300, 800 }, every = 3, chance = 35, effect = "blue magic" },
		{ hastens = { by = 0.44, lasts = 6 }, every = 4, chance = 80, effect = "red magic" },
	},

	summons = {
		most = 4,
		{ "Deathslicer", every = 4, chance = 20 },
	},
})
