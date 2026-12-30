-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the True Frost Flower Asura.
monster("Kusuma", {
	description = "Kusuma",
	health = 7650, experience = 9380, speed = 150,
	outfit = { look = 1068, body = 42, legs = 71, feet = 3, addons = 1 },
	corpse = 28667,
	prey = false,

	boss = { number = 2287, rank = "archfoe" },

	distance = 3, avoids = { "energy" },

	loot = {
		{ "platinum coin", chance = 86, count = 9 }, -- ASSUMED(15.40): the chance
		{ "gold coin", chance = 80, count = { 47, 259 } }, -- ASSUMED(15.40): the chance
		{ "great spirit potion", chance = 26, count = 2 }, -- ASSUMED(15.40): the chance
		{ "golden lotus brooch", chance = 19 }, -- ASSUMED(15.40): the chance
		{ "flask of demonic blood", chance = 17, count = 4 }, -- ASSUMED(15.40): the chance
		{ "peacock feather fan", chance = 17 }, -- ASSUMED(15.40): the chance
		{ "soul orb", chance = 17 }, -- ASSUMED(15.40): the chance
		{ "demonic essence", chance = 16, count = { 2, 3 } }, -- ASSUMED(15.40): the chance
		{ "ultimate health potion", chance = 15, count = { 2, 6 } }, -- ASSUMED(15.40): the chance
		{ "gold ingot", chance = 10, count = 3 }, -- ASSUMED(15.40): the chance
		{ "leaf star", chance = 8.4, count = { 3, 10 } }, -- ASSUMED(15.40): the chance
		{ "small emerald", chance = 8.3, count = 2 }, -- ASSUMED(15.40): the chance
		{ "white pearl", chance = 7.4, count = 3 }, -- ASSUMED(15.40): the chance
		{ "white gem", chance = 6 }, -- ASSUMED(15.40): the chance
		{ 281, chance = 6 }, -- giant shimmering pearl. ASSUMED(15.40): the chance
		{ "blue gem", chance = 5 }, -- ASSUMED(15.40): the chance
		{ "green gem", chance = 5 }, -- ASSUMED(15.40): the chance
		{ "snakebite rod", chance = 5 }, -- ASSUMED(15.40): the chance
		{ "terra hood", chance = 4.7 }, -- ASSUMED(15.40): the chance
		{ "giant emerald", chance = 4.1 }, -- ASSUMED(15.40): the chance
		{ "green piece of cloth", chance = 3 }, -- ASSUMED(15.40): the chance
		{ "necrotic rod", chance = 2.5 }, -- ASSUMED(15.40): the chance
		{ "terra legs", chance = 1.6 }, -- ASSUMED(15.40): the chance
		{ 3007, chance = 1.5 }, -- crystal ring. ASSUMED(15.40): the chance
		{ "muck rod", chance = 1.3 }, -- ASSUMED(15.40): the chance
		{ "oriental shoes", chance = 0.83 }, -- ASSUMED(15.40): the chance
		{ "swamplair armor", chance = 0.5 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = -10, earth = 100, fire = -5, ice = 100, holy = 20, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 365 } },
		{ element = "energy", damage = { 200, 430 }, chance = 18, range = 7, radius = 2, effect = "energy area", missile = "energy", aim = "target" },
		{ element = "energy", damage = { 250, 450 }, chance = 14, length = 5, spread = 3, effect = "energy area" },
	},

	armor = 72, defense = 72, mitigation = 3.36,
	defenses = {
		{ heals = { 200, 430 }, chance = 15, effect = "blue magic" },
	},
})
