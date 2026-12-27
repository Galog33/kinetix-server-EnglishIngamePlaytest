monster("Spirit of Water", {
	health = 1400, experience = 850, speed = 100,
	outfit = { look = 11 },
	race = "undead",
	corpse = 7349,
	light = { level = 4, color = 143 },
	pushes_creatures = false,

	retarget = false,
	steady = 95,
	avoids = { "energy", "poison" },

	says = { "Blubb" },

	resists = { physical = 30, energy = -10, fire = 100, ice = 100, holy = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ leaves = "poison field", every = 1, chance = 50, missile = "poison" },
		{ element = "physical", damage = { 1, 120 }, chance = 40, effect = "energy loss" },
	},
})
