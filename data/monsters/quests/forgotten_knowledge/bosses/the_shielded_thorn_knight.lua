monster("The Shielded Thorn Knight", {
	description = "the shielded Thorn Knight",
	health = 70000, experience = 0, speed = 195,
	outfit = { look = 512, head = 81, body = 121, legs = 121, feet = 121, addons = 3 },

	retarget = false,
	flees_below = 15,
	events = { "ThornKnightDeath", "HealthForgotten" },

	says = { "Together we are unstoppable!", "You will fall before our might!" },

	resists = { death = -100 },
	absorbs = { death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 600, 1000 } },
		{ element = "life drain", damage = { 400, 700 }, chance = 12, length = 4, effect = "poff" },
		{ element = "mana drain", damage = { 1400, 1700 }, chance = 12, length = 9, effect = "biting plant" },
		{ element = "death", damage = { 400, 700 }, chance = 12, length = 9, effect = "death area" },
		{ element = "physical", damage = { 200, 250 }, chance = 20, radius = 10, effect = "blocked hit" },
	},

	armor = 60, defense = 60,
	defenses = {
		{ heals = { 1550, 2550 }, chance = 20, effect = "blue magic" },
		{ hastens = { by = 0.62, lasts = 4 }, every = 1, chance = 12, effect = "red magic" },
	},
})
