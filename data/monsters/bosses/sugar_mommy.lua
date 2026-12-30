monster("Sugar Mommy", {
	description = "Sugar Mommy",
	health = 6000, experience = 6800, speed = 250,
	outfit = { look = 1764, addons = 1 },
	corpse = 48417,
	reward_boss = true,

	boss = { number = 2580, rank = "bane" },

	retarget = { every = 2, chance = 20 },
	distance = 3, steady = 98,
	avoids = { "fire", "poison" },

	says = { "SUGAR!!!" },

	loot = {
		{ "platinum coin", count = 11 },
		{ "cherry", count = 2 },
		{ 48250, chance = 28.555, count = 11 }, -- dark chocolate coin
		{ 48249, chance = 26.465, count = 12 }, -- milk chocolate coin
		{ 48273, chance = 16.465 }, -- taiyaki ice cream
		{ 3039, chance = 11.465 }, -- red gem
		{ 3037, chance = 9.5 }, -- yellow gem
		{ 3038, chance = 4.76 }, -- green gem
		{ "rainbow quartz", chance = 3.7, count = 2 }, -- ASSUMED(15.40): the chance
		{ "dream blossom staff", chance = 0.72 }, -- ASSUMED(15.40): the chance
		{ "cream cake", chance = 0.14 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = 10, earth = -5, fire = -5, ice = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 350 }, chance = 20 },
		{ element = "energy", damage = { 70, 180 }, chance = 50, range = 6, missile = "cherry bomb" },
		{ element = "energy", damage = { 170, 280 }, chance = 25, radius = 6, effect = "purple energy" },
		{ element = "energy", damage = { 250, 310 }, chance = 25, radius = 4, effect = "powerful hearts" },
	},

	armor = 55, defense = 65,
	defenses = {
		{ heals = { 400, 600 }, every = 3, chance = 25, effect = "blue magic" },
	},
})
