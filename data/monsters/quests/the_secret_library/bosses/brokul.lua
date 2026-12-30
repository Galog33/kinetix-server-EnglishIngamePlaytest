monster("Brokul", {
	description = "Brokul",
	health = 50000, experience = 23000, speed = 105,
	outfit = { look = 1076 },
	corpse = 28635,
	light = { level = 4, color = 215 },
	reward_boss = true,

	boss = { number = 1645, rank = "archfoe" },

	retarget = { every = 1, chance = 10 },
	flees_below = 60, steady = 60,

	loot = {
		{ "platinum coin", chance = 80, count = 10 },
		{ "gold coin", chance = 70, count = 60 },
		{ 28702, chance = 70 }, -- true book of death
		{ "gold ingot", chance = 3.448, count = 10 },
		{ "small sapphire", chance = 2.854, count = 10 },
		{ "blue gem", chance = 2.5 },
		{ "broccoli", chance = 2.439, count = 10 },
		{ 3039, chance = 2 }, -- red gem
		{ "black pearl", chance = 1.46 },
		{ "small diamond", chance = 0.498, count = 10 },
		{ "deepling ceremonial dagger", chance = 0.2 },
		{ "deepling fork", chance = 0.2 },
	},

	resists = { energy = -15, earth = 100, fire = 100, ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
		{ element = "holy", damage = { 100, 700 }, chance = 14, length = 8, spread = 3, effect = "death area" },
		{ element = "physical", damage = { 300, 700 }, chance = 18, radius = 4, effect = "explosion" },
		{ element = "fire", damage = { 300, 840 }, chance = 14, length = 8, spread = 3, effect = "burning" },
		{ element = "holy", damage = { 300, 700 }, chance = 14, length = 8, spread = 3, effect = "holy area" },
		{ element = "ice", damage = { 300, 840 }, chance = 29, range = 7, radius = 4, effect = "fire area", aim = "target" },
	},

	armor = 86, defense = 60,
	defenses = {
		{ heals = { 200, 500 }, every = 1, chance = 20, effect = "blue magic" },
		{ heals = { 500, 1000 }, every = 3, chance = 20, effect = "blue magic" },
	},

	summons = {
		most = 5,
		{ "neutral deepling warrior", every = 1, chance = 70 },
	},
})
