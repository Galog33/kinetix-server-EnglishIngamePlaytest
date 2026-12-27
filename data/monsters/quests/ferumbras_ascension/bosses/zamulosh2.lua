monster("Zamulosh2", {
	name = "Zamulosh",
	description = "zamulosh",
	health = 300000, experience = 55000, speed = 160,
	outfit = { look = 862, head = 16, body = 12, legs = 73, feet = 55 },
	race = "undead",
	corpse = 22495,
	pushes_creatures = false,

	retarget = { every = 5, chance = 8 },

	says = { "I AM ZAMULOSH!" },

	resists = { physical = 10, energy = 15, fire = 15, ice = 15, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 1500, 2300 }, every = 3 },
		{ element = "death", damage = { 700, 800 }, every = 1, chance = 10, length = 12, spread = 3, effect = "death area" },
		{ element = "mana drain", damage = { 2600, 3300 }, chance = 20, length = 12, spread = 3, effect = "teleport" },
		{ element = "fire", damage = { 900, 1500 }, chance = 20, length = 6, spread = 2, effect = "fire area" },
		{ slows = { by = 0.6, lasts = 15 }, chance = 35, radius = 8, effect = "red magic" },
	},

	armor = 30, defense = 30,
	defenses = {
		{ heals = { 220, 535 }, chance = 25, effect = "blue magic" },
	},
})
