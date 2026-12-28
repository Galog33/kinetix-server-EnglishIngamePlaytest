monster("Tainted Soul Splinter", {
	description = "tainted soul splinter",
	health = 10000, experience = 0, speed = 200,
	outfit = { look = 1219, head = 94, body = 94, legs = 94, feet = 94 },
	race = "undead",
	corpse = 31160,
	pushes_creatures = false,

	retarget = { every = 5, chance = 20 },
	prefers = {},
	steady = 95,

	immune = { "paralysis", "invisibility" },

	armor = 40, defense = 40,
})
