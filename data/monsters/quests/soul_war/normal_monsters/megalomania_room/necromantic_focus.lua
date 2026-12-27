monster("Necromantic Focus", {
	health = 12000, experience = 0, speed = 0,
	outfit = { item = 7059 },
	race = "undead",
	corpse = 33984,
	mana = 100,

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },
	events = { "NecromanticFocusDeath" },

	immune = { "paralysis" },

	armor = 55, defense = 55,
})
