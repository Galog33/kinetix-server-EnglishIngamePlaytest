monster("Unaz the Mean", {
	description = "Unaz the Mean",
	health = 28000, experience = 22000, speed = 150,
	outfit = { look = 1268, body = 95 },
	race = "undead",
	corpse = 32610,
	illusionable = true, reward_boss = true,

	boss = { number = 1891, rank = "archfoe" },

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	loot = {
		{ "platinum coin", chance = 10, count = 5 },
		{ "mercenary sword", chance = 1.94 },
		{ "fire axe", chance = 1.71 },
		{ "ivory comb", chance = 1 },
		{ "skull coin", chance = 1 },
		{ "moonstone", chance = 1, count = 2 },
		{ "machete", chance = 0.4 },
		{ "skull staff", chance = 0.4 },
		{ "warrior's axe", chance = 0.4 },
		{ "pair of nightmare boots", chance = 0.2 },
		{ "death toll", chance = 0.15 },
		{ "silver hand mirror", chance = 0.15 },
		{ 3039, chance = 0.15, count = 2 }, -- red gem
		{ "diamond", chance = 0.1 },
	},

	resists = { physical = 50, energy = 50, ice = -10, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 500 } },
		{ element = "earth", damage = { 300, 500 }, every = 1.5, chance = 15, radius = 3, effect = "poison hit", missile = "envenomed arrow", aim = "target" },
		{ element = "energy", damage = { 300, 650 }, every = 1.5, chance = 25, length = 4, effect = "energy hit" },
		{ element = "death", damage = { 300, 650 }, every = 1.5, chance = 35, radius = 4, effect = "death area" },
		{ element = "energy", damage = { 300, 650 }, every = 1.5, chance = 20, radius = 4, effect = "energy area" },
	},

	armor = 82, defense = 40,
})
