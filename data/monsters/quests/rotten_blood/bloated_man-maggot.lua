monster("Bloated Man-Maggot", {
	health = 31700, experience = 21570, speed = 195,
	outfit = { look = 1654 },
	race = "undead",
	corpse = 43816,

	bestiary = {
		number = 2392, class = "vermin", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Jaded Roots",
	},

	retarget = { every = 5, chance = 10 },

	says = { "SQUAAASH!", "CHHOOM!!!" },

	loot = {
		{ "crystal coin", chance = 60.7 },
		{ "organic acid", chance = 24.8 },
		{ "might ring", chance = 7.583 },
		{ 3052, chance = 6.62 }, -- life ring
		{ "terra rod", chance = 6.113 },
		{ "small topaz", chance = 6.05, count = 3 },
		{ "devil helmet", chance = 4.58 },
		{ "rotten roots", chance = 4.41 },
		{ "bloated maggot", chance = 4.41 },
		{ "blue gem", chance = 1.11 },
		{ "butcher's axe", chance = 0.749 },
		{ "violet gem", chance = 0.539 },
	},

	resists = { physical = 45, energy = -15, earth = 40, fire = 15, ice = -15, holy = -5, death = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1500 } },
		{ element = "physical", damage = { 1400, 1700 }, every = 2.5, chance = 25, radius = 5, effect = "ghostly bite", aim = "target" },
		{ element = "earth", damage = { 1400, 1900 }, every = 2.5, chance = 20, radius = 5, effect = "big plants" },
		{ element = "physical", damage = { 1400, 1550 }, chance = 20, length = 8, spread = 3, effect = "groundshaker" },
		{ "largefirering", damage = { 1400, 1800 }, every = 2.5, chance = 15 },
	},

	armor = 104, defense = 104, mitigation = 5.07,
})
