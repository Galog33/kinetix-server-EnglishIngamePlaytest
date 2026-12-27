monster("Colerian the Barbarian", {
	description = "Colerian the Barbarian",
	health = 265, experience = 90, speed = 95,
	outfit = { look = 253, head = 77, body = 61, legs = 40, feet = 114 },
	corpse = 7349,
	pushes_creatures = false,

	retarget = false,
	steady = 95,
	avoids = { "fire", "energy", "poison" },

	says = { "Flee, coward!", "You will lose!", "Yeehaawh" },

	resists = { energy = 20, earth = -20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 60 } },
		{ element = "physical", damage = { 0, 40 }, every = 1, chance = 80, range = 5, radius = 1, missile = "piercing bolt", aim = "target" },
	},

	armor = 8,
})
