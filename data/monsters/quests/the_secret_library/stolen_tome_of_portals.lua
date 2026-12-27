monster("Stolen Tome of Portals", {
	health = 10000, experience = 0, speed = 0,
	outfit = { item = 23985 },
	race = "undead",
	pushes_creatures = false,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	events = { "gorzindelDeath" },

	resists = { energy = 10, earth = 50, fire = -10, death = 40 },
	immune = { "paralysis", "invisibility" },

	armor = 28, defense = 33,
})
