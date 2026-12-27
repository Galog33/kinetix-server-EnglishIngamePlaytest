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
		{ "blue tome", chance = 20 },
		{ "teddy bear", chance = 12.5 },
		{ 3007, chance = 8.333 }, -- crystal ring
		{ "white pearl", chance = 25, count = 15 },
		{ "black pearl", chance = 11.111, count = 14 },
		{ "small diamond", chance = 25, count = 5 },
		{ "small sapphire", chance = 25, count = 10 },
		{ "small emerald", chance = 25, count = 10 },
		{ "small amethyst", chance = 25, count = 17 },
		{ "talon", chance = 12.5, count = 7 },
		{ "platinum coin", count = 69 },
		{ "green gem", chance = 20 },
		{ "blue gem", chance = 14.285 },
		{ "might ring", chance = 12.5 },
		{ 3049, chance = 12.5 }, -- stealth ring
		{ "strange symbol", chance = 11.111 },
		{ "life crystal", chance = 12.5 },
		{ "mind stone", chance = 20 },
		{ "gold ring", chance = 20 },
		{ 3098, chance = 20 }, -- ring of healing
		{ "twin axe", chance = 11.111 },
		{ "golden armor", chance = 8.333 },
		{ "magic plate armor", chance = 8.333 },
		{ "demon shield", chance = 12.5 },
		{ "golden boots", chance = 8.333 },
		{ "demon horn", chance = 33.333, count = 2 },
		{ 6299, chance = 25 }, -- death ring
		{ "demonic essence" },
		{ "ruthless axe", chance = 14.285 },
		{ "assassin star", chance = 12.5, count = 44 },
		{ "havoc blade", chance = 16.666 },
		{ "ravenwing", chance = 14.285 },
		{ "great mana potion", chance = 20 },
		{ "great health potion", chance = 20 },
		{ "glacier kilt", chance = 8.333 },
		{ "great spirit potion", chance = 25 },
		{ "ultimate health potion", chance = 25 },
		{ "oceanborn leviathan armor", chance = 16.666 },
		{ "frozen plate", chance = 8.333 },
		{ "spellbook of warding", chance = 20 },
		{ "spellbook of mind control", chance = 11.111 },
		{ "spellbook of lost souls", chance = 16.666 },
		{ "spellscroll of prophecies", chance = 25 },
		{ "spellbook of dark mysteries", chance = 20 },
		{ "ghazbaran oyoroi", chance = 8.333 },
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
