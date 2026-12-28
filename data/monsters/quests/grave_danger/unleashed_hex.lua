-- ASSUMED(15.40): its look and its numbers.
monster("Unleashed Hex", {
	health = 15000, experience = 0, speed = 180,
	outfit = { look = 979 },
	race = "energy",

	prefers = { nearest = 100 },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 500, 1200 } },
	},

	armor = 45, defense = 45,
})
