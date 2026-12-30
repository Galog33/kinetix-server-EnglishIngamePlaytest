monster("Antenna", {
	description = "Antenna",
	health = 5000, experience = 0, speed = 0,
	outfit = { item = 850 },
	race = "undead",

	retarget = { every = 4, chance = 15 },
	prefers = { nearest = 60, weakest = 30, most_harmful = 10 },
	critical = 10,

	immune = { "paralysis", "invisibility" },

	armor = 59, defense = 54, mitigation = 5.9,
})
