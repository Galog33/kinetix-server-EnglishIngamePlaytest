monster("Nightmare Tendril", {
	health = 2100, experience = 0, speed = 75,
	outfit = { look = 681 },
	pushes_creatures = false,

	retarget = false,
	flees_below = 15,

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 } },
		{ drunk = 5, chance = 8, effect = "stun", missile = "earth arrow" },
		{ slows = { by = 0.12, lasts = 3 }, chance = 7, range = 7, effect = "red magic", missile = "death" },
	},

	armor = 10, defense = 10,
})
