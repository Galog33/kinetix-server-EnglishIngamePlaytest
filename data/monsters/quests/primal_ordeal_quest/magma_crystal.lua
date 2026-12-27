monster("Magma Crystal", {
	health = 40000, experience = 0, speed = 0,
	outfit = { item = 21572 },
	race = "fire",
	pushes_creatures = false,

	prefers = { nearest = 100 },

	immune = { "paralysis", "outfit", "invisibility" },

	defenses = {
		{ heals = 200, every = 1, effect = "blue magic" },
	},
})
