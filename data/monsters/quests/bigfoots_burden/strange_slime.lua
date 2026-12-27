monster("Strange Slime", {
	health = 15, experience = 0, speed = 0,
	outfit = { look = 19 },
	race = "venom",
	hostile = false, pushes_creatures = false,

	retarget = { every = 5, chance = 8 },
	avoids = { "fire", "energy", "poison" },

	immune = { "paralysis", "invisibility" },
})
