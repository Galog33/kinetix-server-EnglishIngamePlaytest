monster("Bloated Man-Maggot", {
	health = 31700, experience = 21570, speed = 195,
	outfit = { look = 1654 },
	race = "undead",
	corpse = 43816,
	mana = 305, convinceable = true,

	bestiary = {
		number = 2392, class = "vermin", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Jaded Roots",
	},

	retarget = { every = 5, chance = 10 },

	loot = {
		{ "crystal coin", chance = 9.809 },
		{ "organic acid", chance = 8.838 },
		{ "might ring", chance = 7.583 },
		{ "small emerald", chance = 6.912, count = 5 },
		{ "rotten roots", chance = 6.536 },
		{ "bloated maggot", chance = 6.155 },
		{ "terra rod", chance = 6.113 },
		{ "butcher's axe", chance = 6.029 },
		{ "blue gem", chance = 5.909 },
		{ "violet gem", chance = 5.361 },
	},

	resists = { physical = 45, energy = -15, earth = 40, fire = 15, ice = -15, holy = -5, death = 5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1500 } },
		{ element = "physical", damage = { 1400, 1700 }, every = 2.5, chance = 25, radius = 5, effect = "ghostly bite", aim = "target" },
		{ element = "earth", damage = { 1400, 1900 }, every = 2.5, chance = 20, radius = 5, effect = "big plants" },
		{ element = "physical", damage = { 1400, 1550 }, chance = 20, length = 8, spread = 3, effect = "groundshaker" },
		{ "largefirering", damage = { 1400, 1800 }, every = 2.5, chance = 15 },
	},

	armor = 104, defense = 104, mitigation = 3.16,
})
