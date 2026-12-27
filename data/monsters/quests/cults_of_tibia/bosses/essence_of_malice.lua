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
	events = { "CultsOfTibiaBossDeath" },

	says = { "Your demised will please me!", "You will suffer!" },

	loot = {
		{ "silver token", chance = 2.732 },
		{ "gold token", chance = 1.53 },
		{ "gold coin", count = 200 },
		{ "platinum coin", chance = 29.84, count = 57 },
		{ "lightning legs", chance = 8.723 },
		{ "yellow gem", chance = 29.46 },
		{ "demon shield", chance = 2.27 },
		{ "shockwave amulet", chance = 15.1 },
		{ "witch hat", chance = 9.51 },
		{ "mysterious remains" },
		{ "small amethyst", chance = 14.7, count = 10 },
		{ "small amethyst", chance = 12.259, count = 10 },
		{ "odd organ" },
		{ "energy bar", chance = 16.872, count = 3 },
		{ 23529, chance = 8.762 }, -- ring of blue plasma
		{ "ultimate health potion", chance = 27.652, count = 10 },
		{ "blade of corruption", chance = 3.775 },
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
