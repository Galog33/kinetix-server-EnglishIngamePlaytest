monster("Zamulosh3", {
	name = "Zamulosh",
	description = "Zamulosh",
	health = 1000, experience = 55000, speed = 160,
	outfit = { look = 862, head = 16, body = 12, legs = 73, feet = 55 },
	race = "undead",
	corpse = 22495,
	pushes_creatures = false,

	retarget = { every = 5, chance = 8 },
	events = { "ZamuloshClone" },

	says = { "I AM ZAMULOSH!" },

	resists = { physical = 10, energy = 15, earth = 100, fire = 15, ice = 15, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 200, 300 }, every = 3 },
		{ slows = { by = 0.7, lasts = 8 }, every = 1, chance = 10, radius = 8, effect = "red magic" },
	},

	armor = 10, defense = 5,
})
