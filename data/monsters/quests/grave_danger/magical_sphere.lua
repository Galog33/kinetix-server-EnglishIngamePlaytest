monster("Magical Sphere", {
	description = "Magical Sphere",
	health = 20000, experience = 0, speed = 0,
	outfit = { look = 979 },
	race = "energy",
	illusionable = true, pushes_items = false, pushes_creatures = false,

	retarget = { every = 5, chance = 20 },
	prefers = {},
	steady = 95,
	avoids = { "energy", "poison" },
	events = { "sphere_death" },

	resists = { death = -20 },
	immune = { "paralysis", "invisibility" },

	armor = 40, defense = 40,
})
