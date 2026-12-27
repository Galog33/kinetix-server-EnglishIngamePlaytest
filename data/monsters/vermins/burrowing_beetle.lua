monster("Burrowing Beetle", {
	health = 450, experience = 165, speed = 85,
	outfit = { look = 83 },
	race = "venom",
	corpse = 6024,

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 80,

	attacks = {
		{ "melee", damage = { 0, 95 } },
		{ element = "earth", damage = { 0, 45 }, chance = 10, range = 1, missile = "poison" },
		{ leaves = "poison field", chance = 10, radius = 1 },
	},

	armor = 15, defense = 15,
	defenses = {
		{ hastens = { by = 0.2, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
