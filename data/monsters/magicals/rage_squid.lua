monster("Rage Squid", {
	health = 17000, experience = 16300, speed = 215,
	outfit = { look = 1059, head = 94, body = 78, legs = 79, feet = 57 },
	race = "undead",
	corpse = 28782,

	bestiary = {
		number = 1668, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Secret Library (fire section).",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	loot = {
		{ 28570, chance = 10 }, -- glowing rune
		{ "great spirit potion", chance = 10, count = 3 },
		{ "fire mushroom", chance = 10, count = 6 },
		{ "small amethyst", chance = 90, count = 5 },
		{ "slime heart", chance = 3 },
		{ "piece of dead brain", chance = 4.9 },
		{ "platinum coin", count = 6 },
		{ "ultimate health potion", chance = 10, count = 3 },
		{ "small topaz", chance = 90, count = 5 },
		{ "small emerald", chance = 90, count = 5 },
		{ 3039, chance = 9.8, count = 5 }, -- red gem
		{ "orb", chance = 66, count = 5 },
		{ "purple tome", chance = 6.333 },
		{ "great mana potion", chance = 10, count = 3 },
		{ "demonic essence", chance = 4.3 },
		{ 28568, chance = 10 }, -- inkwell
		{ "small ruby", chance = 90, count = 5 },
		{ "talon", chance = 8.99 },
		{ "might ring", chance = 4.99 },
		{ "devil helmet", chance = 6.99 },
		{ "demonrage sword", chance = 0.4 },
		{ 7393, chance = 0.39 }, -- demon trophy
		{ "giant sword", chance = 0.25 },
		{ "demon shield", chance = 0.25 },
		{ "magic plate armor", chance = 0.15 },
		{ "platinum amulet", chance = 0.35 },
		{ "wand of everblazing", chance = 0.3 },
		{ "fire axe", chance = 0.5 },
	},

	resists = { fire = 100, ice = -15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
		{ element = "fire", damage = { 200, 280 }, every = 1, chance = 15, range = 7, effect = "burning", missile = "flaming arrow" },
		{ element = "fire", damage = { 200, 380 }, chance = 10, range = 7, missile = "fire" },
		{ element = "life drain", damage = { 175, 200 }, chance = 10, length = 5, effect = "red magic" },
		{ element = "fire", damage = { 200, 475 }, chance = 12, radius = 3, effect = "burning" },
		{ element = "fire", damage = { 200, 475 }, chance = 10, radius = 2, effect = "fire area" },
	},

	armor = 78, defense = 78, mitigation = 2.16,
})
