monster("Energuardian of Tales", {
	health = 14000, experience = 11361, speed = 210,
	outfit = { look = 1063, head = 86, body = 85, legs = 82, feet = 93, addons = 3 },
	race = "undead",
	corpse = 28873,

	bestiary = {
		number = 1666, class = "inkborn", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "The Secret Library (energy section).",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "fire", "poison" },

	says = { "Die, enervating mortal!", "Let the energy flow!" },

	loot = {
		{ 28569, chance = 58.1, count = 5 }, -- book page
		{ "small amethyst", chance = 55.8, count = 10 },
		{ 28570, chance = 20.3, count = 5 }, -- glowing rune
		{ "ultimate health potion", chance = 13.2 },
		{ "ultimate mana potion", chance = 10 },
		{ "spellbook of warding", chance = 9.23 },
		{ "lightning legs", chance = 7.64 },
		{ "flash arrow", chance = 7.53, count = 15 },
		{ "wand of starstorm", chance = 6.99 },
		{ "lightning pendant", chance = 4.41, count = 2 },
		{ "platinum amulet", chance = 2.31 },
		{ "might ring", chance = 2.28 },
		{ "wand of defiance", chance = 1.29 },
		{ "spellweaver's robe", chance = 0.958 },
		{ "shockwave amulet", chance = 0.771 },
	},

	resists = { energy = 100, earth = -12 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 10, 550 } },
		{ element = "energy", damage = { 100, 555 }, every = 1, chance = 13, radius = 3, effect = "energy area" },
	},

	armor = 77, defense = 40, mitigation = 3.08,
})
