-- The Shatterer as long as chains hold him.
monster("The Fettered Shatterer", {
	health = 220000, experience = 0, speed = 0,
	outfit = { look = 842, head = 77, body = 132, legs = 21, feet = 20 },
	race = "fire",
	pushes_creatures = false,

	retarget = { every = 5, chance = 8 },

	says = {
		"RAAAAR! I! WILL! SHATTER! ALL!!",
		"WANT! TO! BREAK! FREE!!",
		"CRASH! BOOM! BANG! AHAHAHAAH!",
		"I WILL BREAK THE WORLD LIKE GLASS!",
	},

	immune = { "paralysis", "invisibility" },

	armor = 55, defense = 65,
})
