monster("Destroyed Pillar", {
	health = 20000, experience = 0, speed = 0,
	outfit = { item = 7811 },
	race = "undead",
	hostile = false, pushes_items = false, pushes_creatures = false,

	retarget = { every = 4, chance = 5 },
	steady = 95,

	immune = { "paralysis", "invisibility" },

	armor = 35, defense = 35,
})
