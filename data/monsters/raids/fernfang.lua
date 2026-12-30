monster("Fernfang", {
	description = "Fernfang",
	health = 400, experience = 600, speed = 120,
	outfit = { look = 206 },
	corpse = 18285,
	reward_boss = true,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 70, weakest = 10, most_harmful = 50 },
	distance = 4,

	says = { "You desecrated this place!", "Yoooohuuuu!", "I will cleanse this isle!", "Grrrrrrr" },

	loot = {
		{ 9646 }, -- book of prayers
		{ 3031, count = 95 }, -- gold coin
		{ 3035, chance = 93, count = 3 }, -- platinum coin
		{ 3736, chance = 86 }, -- star herb
		{ 11492, chance = 53 }, -- rope belt
		{ 3050, chance = 40 }, -- power ring
		{ 11493, chance = 40 }, -- safety pin
		{ 3037, chance = 33 }, -- yellow gem
		{ 2885, chance = 20 }, -- brown flask
		{ 237, chance = 20 }, -- strong mana potion
		{ 2914, chance = 13 }, -- lamp
		{ 3289, chance = 13 }, -- staff
		{ 5786, chance = 13 }, -- wooden whistle
		{ 3147, chance = 7 }, -- blank rune
		{ 3600, chance = 7 }, -- bread
		{ 3563, chance = 7 }, -- green tunic
		{ 3061, chance = 7 }, -- life crystal
		{ 3738, chance = 7 }, -- sling herb
		{ 3012, chance = 7 }, -- wolf tooth chain
		{ "ankh", chance = 1.6 }, -- ASSUMED(15.40): the chance
		{ "grave flower", chance = 1.5 }, -- ASSUMED(15.40): the chance
		{ 2815, chance = 1.4 }, -- scroll. ASSUMED(15.40): the chance
		{ "sandals", chance = 0.95 }, -- ASSUMED(15.40): the chance
	},

	resists = { earth = 50, ice = 70 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 50 } },
		{ element = "holy", damage = { 65, 180 }, every = 1, chance = 13, range = 7, effect = "holy", missile = "small holy" },
		{ element = "mana drain", damage = { 20, 45 }, every = 1, chance = 25, range = 7, effect = "red magic" },
	},

	armor = 15, defense = 10,
	defenses = {
		{ heals = { 10, 200 }, chance = 15, effect = "blue magic" },
		{ hastens = { by = 0.28, lasts = 10 }, every = 1, chance = 7, effect = "red magic" },
		{ becomes = { monster = "War Wolf", lasts = 14 }, every = 1, chance = 5, effect = "blue magic" },
	},

	summons = {
		most = 3,
		{ "War Wolf", every = 1, chance = 13 },
	},
})
