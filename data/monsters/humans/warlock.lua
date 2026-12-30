monster("Warlock", {
	health = 3500, experience = 4000, speed = 115,
	outfit = { look = 130, body = 52, legs = 128, feet = 95, addons = 1 },
	corpse = 18246,

	bestiary = {
		number = 10, class = "human", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Demona, Ghostland (Banshee Quest area), Temple of Xayepocax, Oasis Tomb, Kharos, Magician Quarter, beneath Fenrock, The Arcanum.",
	},

	prefers = { nearest = 100 },
	distance = 4, flees_below = 900,

	says = {
		"Even a rat is a better mage than you!",
		"Learn the secret of our magic! YOUR death!",
		"We don't like intruders!",
	},

	loot = {
		{ "red tome", chance = 0.3 },
		{ "candlestick", chance = 1.5 },
		{ "piggy bank", chance = 0.06 },
		{ "ring of the sky", chance = 0.43 },
		{ 3007, chance = 0.7 }, -- crystal ring
		{ "small sapphire", chance = 1.19 },
		{ "gold coin", chance = 29.34, count = 80 },
		{ "talon", chance = 1.15 },
		{ 3051, chance = 2.2 }, -- energy ring
		{ "mind stone", chance = 2 },
		{ "stone skin amulet", chance = 0.33 },
		{ "poison dagger", chance = 7.6 },
		{ "skull staff", chance = 6.37 },
		{ "golden armor", chance = 0.24 },
		{ 3509, chance = 1 }, -- inkwell
		{ "blue robe", chance = 1.41 },
		{ "cherry", chance = 19, count = 4 },
		{ "bread", chance = 9 },
		{ "dark mushroom", chance = 3 },
		{ "assassin star", chance = 3.5, count = 4 },
		{ "assassin star", chance = 3.47, count = 4 },
		{ "great mana potion", chance = 4.76 },
		{ "great health potion", chance = 5.19 },
		{ "lightning robe", chance = 1 },
		{ "luminous orb", chance = 0.51 },
	},

	resists = { physical = -5, energy = 100, earth = 95, fire = 100, ice = 100, holy = -8 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 130 } },
		{ element = "energy", damage = { 90, 180 }, chance = 25, range = 7, missile = "energy" },
		{ "warlock skill reducer", chance = 5, range = 5 },
		{ element = "mana drain", damage = { 0, 120 }, chance = 10, range = 7 },
		{ element = "fire", damage = { 50, 180 }, chance = 20, range = 7, radius = 3, effect = "fire area", missile = "burst arrow", aim = "target" },
		{ leaves = "fire field", chance = 10, range = 7, radius = 2, missile = "fire", aim = "target" },
		{ element = "energy", damage = { 150, 230 }, chance = 10, length = 8, effect = "big clouds" },
		{ slows = { by = 0.6, lasts = 20 }, chance = 15, range = 7, effect = "red magic" },
	},

	armor = 33, defense = 20, mitigation = 2.09,
	defenses = {
		{ heals = { 100, 225 }, chance = 20, effect = "blue magic" },
		{ invisible = 10, chance = 20, effect = "blue magic" },
	},

	summons = {
		most = 1,
		{ "stone golem", chance = 10 },
	},
})
