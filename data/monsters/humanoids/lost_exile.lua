monster("Lost Exile", {
	health = 1600, experience = 1800, speed = 125,
	outfit = { look = 537 },
	corpse = 17684,
	prey = false,

	bestiary = {
		number = 1529, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "South east of the Gnome Deep Hub's entrance.",
	},

	retarget = { every = 5, chance = 10 },
	avoids = { "fire", "energy", "poison" },

	says = { "**", "**" },

	loot = {
		{ "gold coin", count = 200 },
		{ "platinum coin", chance = 60.24, count = 2 },
		{ "brown mushroom", chance = 16.9, count = 2 },
		{ 12600, chance = 13.1 }, -- coal
		{ "holy ash", chance = 13.1 },
		{ "red hair dye", chance = 12.62 },
		{ "wimp tooth chain", chance = 11.9 },
		{ "strong health potion", chance = 10.95, count = 3 },
		{ "small topaz", chance = 10.24 },
		{ "lost husher's staff", chance = 9.47 },
		{ "bone fetish", chance = 8.881 },
		{ "great mana potion", chance = 8.33, count = 2 },
		{ "basalt fetish", chance = 8.1 },
		{ "bonecarving knife", chance = 8.1 },
		{ "basalt figurine", chance = 8.1 },
		{ "skull shatterer", chance = 7.62 },
		{ 3097, chance = 2.38 }, -- dwarven ring
		{ "buckle", chance = 1.9 },
		{ "guardian shield", chance = 1.43 },
		{ "knight axe", chance = 0.95 },
		{ "clay lump", chance = 0.71 },
		{ "fire axe", chance = 0.71 },
		{ "skull staff", chance = 0.48 },
		{ "suspicious device", chance = 0.25 },
		{ "terra boots", chance = 0.24 },
		{ "tower shield", chance = 0.24 },
		{ "terra legs", chance = 0.24 },
		{ "spiked squelcher", chance = 0.24 },
	},

	resists = { physical = 5, energy = 10, earth = 100, fire = 25, ice = 15, holy = -10, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 120 } },
		{ "sudden death rune", damage = { 150, 350 }, chance = 15, range = 3 },
		{ element = "mana drain", damage = { 150, 250 }, chance = 15, range = 3, length = 5, spread = 5, effect = "smoke" },
		{ element = "life drain", damage = { 150, 290 }, chance = 15, range = 3, length = 5, spread = 5, effect = "poison area", missile = "large rock" },
		{ "sudden death rune", damage = { 70, 250 }, chance = 15, range = 7 },
		{ drunk = 5, chance = 10, range = 7, missile = "energy" },
	},

	armor = 55, defense = 20, mitigation = 2.13,
	defenses = {
		{ heals = { 0, 160 }, chance = 20, effect = "blue magic" },
	},
})
