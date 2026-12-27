monster("Fury of the Emperor", {
	description = "Fury of the Emperor",
	health = 51000, experience = 550, speed = 225,
	outfit = { look = 351 },
	race = "undead",
	corpse = 11361,
	reward_boss = true,

	retarget = { every = 5, chance = 8 },
	flees_below = 366,
	events = { "WrathOfTheEmperorBossDeath" },

	resists = { physical = -10, energy = -10, earth = 100, fire = 10, holy = -15, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 85, attack = 145 },
		{ element = "physical", damage = { 250, 450 }, every = 3, chance = 17, length = 8, spread = 3, effect = "energy loss" },
		{ element = "physical", damage = { 100, 700 }, every = 3, chance = 10, range = 7, effect = "death area", missile = "sudden death" },
		{ slows = { by = 0.6, lasts = 20 }, every = 1, chance = 10, range = 7, effect = "red magic" },
		{ element = "life drain", damage = { 400, 650 }, chance = 21, radius = 6, effect = "poff" },
	},

	armor = 65, defense = 55,

	summons = {
		most = 2,
		{ "Draken Warmaster", chance = 10 },
	},
})
