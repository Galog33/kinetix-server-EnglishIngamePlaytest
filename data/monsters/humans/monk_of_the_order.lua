monster("Monk of the Order", {
	health = 240, experience = 200, speed = 120,
	outfit = { look = 57 },
	corpse = 18090,
	illusionable = true,

	prefers = { nearest = 70, weakest = 20, most_harmful = 10 },
	avoids = { "fire", "energy", "poison" },

	resists = { physical = -1, holy = 1, death = 1 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 130 } },
	},

	defense = 30,
	defenses = {
		{ heals = { 30, 50 }, chance = 15, effect = "blue magic" },
		{ hastens = { by = 0.3, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
