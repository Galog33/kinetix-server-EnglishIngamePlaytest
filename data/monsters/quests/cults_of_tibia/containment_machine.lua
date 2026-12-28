monster("Containment Machine", {
	health = 6500, experience = 0, speed = 0,
	outfit = { item = 8988 },
	race = "undead",
	events = { "MachineDeath" },
	pushes_creatures = false,

	retarget = { every = 4, chance = 20 },
	prefers = { nearest = 100 },
	steady = 95,

	resists = { energy = 5, earth = 5, fire = 5, ice = 5 },
	immune = { "paralysis", "invisibility" },

	armor = 35, defense = 50,
})
