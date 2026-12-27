monster("Alchemist Container", {
	description = "Alchemist Container",
	health = 1200, experience = 0, speed = 0,
	outfit = { item = 39952 },
	race = "undead",
	corpse = 39949,

	retarget = { every = 4, chance = 15 },
	prefers = { nearest = 60, weakest = 30, most_harmful = 10 },
	critical = 10,

	immune = { "paralysis", "invisibility" },

	armor = 59, defense = 54, mitigation = 3.7,
})
