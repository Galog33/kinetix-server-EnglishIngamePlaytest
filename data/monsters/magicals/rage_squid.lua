monster("Rage Squid", {
	health = 17000, experience = 16300, speed = 215,
	outfit = { look = 1059, head = 94, body = 78, legs = 79, feet = 57 },
	race = "undead",
	corpse = 28782,

	bestiary = {
		number = 1668, class = "inkborn", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Secret Library (fire section).",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	says = { "Your game is over!", "Zarooshh zarooshh!" },

	loot = {
		{ "platinum coin", count = 6 },
		{ "ultimate health potion", chance = 30.3, count = 5 },
		{ "great mana potion", chance = 19.3, count = 3 },
		{ 28570, chance = 18.9, count = 3 }, -- glowing rune
		{ "great spirit potion", chance = 18.7, count = 3 },
		{ "fire mushroom", chance = 15, count = 6 },
		{ 28568, chance = 10 }, -- inkwell
		{ "small topaz", chance = 7.71, count = 5 },
		{ "small emerald", chance = 7.69, count = 5 },
		{ "small amethyst", chance = 7.47, count = 5 },
		{ "small ruby", chance = 7.38, count = 5 },
		{ "demonic essence", chance = 7.34 },
		{ "fire axe", chance = 6 },
		{ "slime heart", chance = 3 },
		{ "talon", chance = 2.59 },
		{ 3039, chance = 2.21 }, -- red gem
		{ "giant sword", chance = 2.2 },
		{ "orb", chance = 2.15 },
		{ "demon shield", chance = 2.08 },
		{ "platinum amulet", chance = 2.04 },
		{ "might ring", chance = 1.78 },
		{ "demonrage sword", chance = 1.46 },
		{ "piece of dead brain", chance = 1.1 },
		{ "purple tome", chance = 1.04 },
		{ "devil helmet", chance = 0.845 },
		{ "wand of everblazing", chance = 0.3 },
		{ "magic plate armor", chance = 0.272 },
		{ 7393, chance = 0.0304 }, -- demon trophy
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

	armor = 78, defense = 78, mitigation = 3.45,
})
