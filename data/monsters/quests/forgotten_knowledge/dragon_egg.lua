monster("Dragon Egg", {
	health = 5000, experience = 0, speed = 0,
	outfit = { item = 25077 },
	race = "undead",
	pushes_items = false, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	events = { "DragonEggPrepareDeath", "DragonEggHealthChange" },

	resists = { fire = 10 },
	absorbs = { fire = 100 },
	immune = { "paralysis", "outfit", "invisibility" },

	armor = 10, defense = 5,
})
