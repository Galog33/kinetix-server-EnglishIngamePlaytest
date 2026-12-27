monster("Wine Cask", {
	health = 30000, experience = 0, speed = 0,
	outfit = { item = 2521 },
	hostile = false, pushes_creatures = false,

	retarget = { every = 4, chance = 20 },
	steady = 95,
	events = { "Splash" },

	resists = { fire = -25, ice = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	armor = 35, defense = 35,
})
