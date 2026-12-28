monster("Snail Slime", {
	health = 5000, experience = 0, speed = 90,
	outfit = { look = 19 },
	race = "venom",
	pushes_creatures = false,


	resists = { energy = -5, earth = 100, fire = 100 },
	absorbs = { fire = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 600 } },
	},

	armor = 15, defense = 15,
})
