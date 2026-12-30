monster("The Flaming Orchid", {
	description = "a flaming orchid",
	health = 4000, experience = 8500, speed = 210,
	outfit = { look = 150, head = 114, body = 94, legs = 78, feet = 79, addons = 1 },
	corpse = 21987, -- review later
	illusionable = true,

	boss = { number = 1136, rank = "archfoe" },

	prefers = { nearest = 100 },
	steady = 80,

	shouts = { "I will end your torment. Do not run, little mortal.", "*SNIFF* *SNIFF* BLOOD! I CAN SMELL YOU, MORTAL!!" },
	speaks = { every = 2, chance = 7 },

	loot = {
		{ "gold coin", count = 250 },
		{ "flask of demonic blood", chance = 37.7 },
		{ "gold ingot", chance = 29.7, count = 5 },
		{ "assassin star", chance = 29.7, count = 13 },
		{ "golden lotus brooch", chance = 19.74 },
		{ "soul orb", chance = 19.53 },
		{ 3039, chance = 18.2 }, -- red gem
		{ 3007, chance = 17 }, -- crystal ring
		{ "great mana potion", chance = 17 },
		{ "peacock feather fan", chance = 16.87 },
		{ "green gem", chance = 15.78 },
		{ "platinum coin", chance = 9.24, count = 10 },
		{ "small amethyst", chance = 8.31, count = 2 },
		{ "small amethyst", chance = 8.31, count = 2 },
		{ "violet gem", chance = 3.9 }, -- ASSUMED(15.40): the chance
		{ "underworld rod", chance = 2.2 }, -- ASSUMED(15.40): the chance
		{ "assassin dagger", chance = 1.89 },
		{ 6299, chance = 1.89 }, -- death ring
		{ "magma coat", chance = 1.05 },
		{ "moonlight rod", chance = 1.05 },
		{ "necrotic rod", chance = 1.05 },
		{ "ultimate health potion", chance = 0.7, count = 4 },
		{ "oriental shoes", chance = 0.49 },
		{ "demonic essence", chance = 0.33 },
		{ "great spirit potion", chance = 0.33 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 25 } },
		{ element = "death", damage = { 400, 700 }, every = 1, chance = 10, range = 7, effect = "teleport" },
		{ "ignite", chance = 20, range = 7 },
		{ "big death wave", damage = { 0, 500 }, every = 4, chance = 18 }, -- review later
		{ "aggressivelavawave", damage = { 0, 200 }, every = 5, chance = 19 }, -- review later
		{ element = "fire", damage = { 100, 250 }, every = 6, chance = 20, range = 5, radius = 7, effect = "fire area", missile = "fire" },
	},

	armor = 55, defense = 55,
	defenses = {
		{ heals = { 50, 280 }, chance = 15, effect = "blue magic" },
		{ hastens = { by = 0.32, lasts = 5 }, chance = 15, effect = "red magic" },
		{ invisible = 10, every = 1, effect = "blue magic" },
	},
})
