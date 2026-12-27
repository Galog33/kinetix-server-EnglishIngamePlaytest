monster("Pillar of Protection", {
	health = 20000, experience = 0, speed = 0,
	outfit = { item = 11427 },
	race = "undead",
	pushes_items = false,

	retarget = { every = 4, chance = 20 },
	steady = 95,
	events = { "DestroyedPillar" },

	immune = { "paralysis", "invisibility" },

	armor = 35, defense = 50,
})
