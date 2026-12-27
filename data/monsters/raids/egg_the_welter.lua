monster("Egg", {
	description = "Egg",
	health = 800, experience = 0, speed = 0,
	outfit = { item = 4839 },
	pushes_items = false, pushes_creatures = false, shy = true,

	retarget = false,
	prefers = { nearest = 100 },
	events = { "TheWelterEgg" },

	immune = { "paralysis", "outfit", "invisibility" },

	armor = 10, defense = 5,
})
