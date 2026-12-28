monster("Regenerating Mass", {
	health = 110000, experience = 0, speed = 160,
	outfit = { look = 238 },
	race = "venom",
	illusionable = true,

	flees_below = 85, steady = 80,
	avoids = { "fire", "energy" },

	resists = { energy = 10, earth = 100, fire = -25, ice = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 440 } },
	},

	armor = 20, defense = 20,
	defenses = {
		{ heals = { 880, 1050 }, chance = 10, effect = "blue magic" },
	},
})
