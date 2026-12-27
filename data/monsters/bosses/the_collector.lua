monster("The Collector", {
	description = "The Collector",
	health = 340, experience = 100, speed = 97,
	outfit = { look = 261 },
	race = "undead",
	corpse = 9695,
	reward_boss = true, pushes_creatures = false,

	retarget = { every = 2, chance = 5 },
	flees_below = 20, steady = 50,

	says = { "Leave as long as you can." },

	resists = { energy = -20, ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 100, attack = 40 },
		{ slows = { by = 0.8, lasts = 20 }, every = 1, chance = 13, length = 8, effect = "energy hit" },
		{ element = "physical", damage = { 0, 85 }, every = 1, chance = 15, range = 7, missile = "large rock" },
		{ "melee", damage = { 10, 80 }, chance = 15 },
	},

	armor = 25, defense = 26,
})
