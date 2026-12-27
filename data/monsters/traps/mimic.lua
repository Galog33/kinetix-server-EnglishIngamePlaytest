monster("Mimic", {
	health = 1200, experience = 0, speed = 85,
	outfit = { look = 92 },
	corpse = 2472,
	pushes_creatures = false,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	distance = 5, steady = 0,

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	armor = 2, defense = 3,
})
