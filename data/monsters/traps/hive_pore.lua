monster("Hive Pore", {
	health = 1, experience = 0, speed = 0,
	outfit = { item = 14064 },
	race = "venom",
	pushes_creatures = false,

	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "outfit", "invisibility" },

	defenses = {
		{ every = 30, radius = 3, effect = "poison hit" },
	},

	summons = {
		most = 3,
		{ "Lesser Swarmer", every = 30 },
	},
})
