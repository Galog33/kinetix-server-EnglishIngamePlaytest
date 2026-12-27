monster("Spider Queen", {
	health = 10000, experience = 120, speed = 140,
	outfit = { look = 219 },
	race = "venom",
	corpse = 6060,
	pushes_creatures = false,

	retarget = { every = 5, chance = 8 },
	avoids = { "fire", "energy", "poison" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, drown = 100, ice = 100, holy = 100, death = 100 },

	attacks = {
		{ "spider queen wrap", every = 5, range = 1 },
	},

	armor = 10, defense = 5,
	defenses = {
		{ hastens = { by = 0.48, lasts = 5 }, every = 1, chance = 10, effect = "red magic" },
	},
})
