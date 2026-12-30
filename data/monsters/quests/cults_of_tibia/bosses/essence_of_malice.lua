monster("Essence of Malice", {
	description = "Essence of Malice",
	health = 250000, experience = 150000, speed = 160,
	outfit = { look = 351 },
	race = "undead",
	corpse = 10445,
	light = { level = 4, color = 119 },
	reward_boss = true,

	boss = { number = 1487, rank = "archfoe" },

	retarget = { every = 4, chance = 5 },
	flees_below = 366, steady = 95,

	says = { "Your demised will please me!", "You will suffer!" },

	loot = {
		{ "gold coin", count = 200 },
		{ "mysterious remains" },
		{ "odd organ" },
		{ "plasma pearls", chance = 98.7 },
		{ "wand of inferno", chance = 64.6 },
		{ "great mana potion", chance = 59.5 },
		{ "great spirit potion", chance = 58.2 },
		{ "platinum coin", chance = 29.84, count = 57 },
		{ "yellow gem", chance = 29.46 },
		{ "ultimate health potion", chance = 27.652, count = 10 },
		{ "green gem", chance = 25.3 },
		{ "small emerald", chance = 24.1 },
		{ "small sapphire", chance = 21.5 },
		{ "small topaz", chance = 19 },
		{ 3039, chance = 17.7 }, -- red gem
		{ "energy bar", chance = 16.872, count = 3 },
		{ "fire axe", chance = 16.5 },
		{ "shockwave amulet", chance = 15.1 },
		{ "small amethyst", chance = 14.7, count = 10 },
		{ "small diamond", chance = 12.7 },
		{ 281, chance = 12.7 }, -- giant shimmering pearl
		{ "small amethyst", chance = 12.259, count = 10 },
		{ "wand of everblazing", chance = 10.9 },
		{ "magma monocle", chance = 9.57 },
		{ "witch hat", chance = 9.51 },
		{ 23529, chance = 8.762 }, -- ring of blue plasma
		{ "lightning legs", chance = 8.723 },
		{ "wand of defiance", chance = 6.93 },
		{ "noble axe", chance = 6.38 },
		{ "violet gem", chance = 4.65 },
		{ "blade of corruption", chance = 3.775 },
		{ 23531, chance = 3.19 }, -- ring of green plasma
		{ "silver token", chance = 2.732 },
		{ "demon shield", chance = 2.27 },
		{ 23533, chance = 2.13 }, -- ring of red plasma
		{ "gold token", chance = 1.53 },
		{ "blood of the mountain", chance = 1.27 },
	},

	resists = { energy = -50, earth = -50, fire = -50, ice = 50, holy = -50, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 603 } },
		{ "ghastly dragon curse", chance = 5, range = 5 },
		-- poison
		{ over_time = { condition = "poison", total = { 520, 780 }, every = 2 }, chance = 10, range = 5, effect = "small clouds" },
		{ element = "life drain", damage = { 80, 230 }, chance = 15, range = 7, effect = "red magic" },
		{ element = "death", damage = { 120, 250 }, chance = 10, length = 8, effect = "energy loss" },
		{ element = "death", damage = { 110, 180 }, chance = 15, radius = 4, effect = "death area" },
		{ slows = { by = 0.8, lasts = 30 }, chance = 20, range = 7, effect = "small clouds" },
	},

	armor = 35, defense = 35,
})
