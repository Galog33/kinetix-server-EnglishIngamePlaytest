monster("Wrath of the Emperor", {
	description = "Wrath of the Emperor",
	health = 55000, experience = 600, speed = 205,
	outfit = { look = 351 },
	race = "undead",
	corpse = 11361,
	reward_boss = true,

	retarget = { every = 5, chance = 8 },
	flees_below = 366,
	events = { "WrathOfTheEmperorBossDeath" },

	shouts = {
		"YOU DON'T EVEN UNDERSTAND WHOM YOU ARE SERVING!",
		"FLEE AND NEVER RETURN!",
		"YOU HAVE BEEN USED AND FOOLED!",
		"I WILL STOP YOU ONCE AND FOR ALL!",
	},

	resists = { physical = -5, energy = -10, earth = 100, fire = 60, holy = -15, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 55, attack = 115 },
		{ element = "physical", damage = { 150, 250 }, every = 3, chance = 17, length = 8, spread = 3, effect = "energy loss" },
		{ element = "physical", damage = { 0, 500 }, every = 3, chance = 10, range = 7, effect = "death area", missile = "sudden death" },
		{ slows = { by = 0.6, lasts = 20 }, every = 1, chance = 10, range = 7, effect = "red magic" },
		{ element = "life drain", damage = { 200, 450 }, chance = 21, radius = 6, effect = "poff" },
	},

	armor = 45, defense = 35,

	summons = {
		most = 2,
		{ "Draken Warmaster", chance = 10 },
	},
})
