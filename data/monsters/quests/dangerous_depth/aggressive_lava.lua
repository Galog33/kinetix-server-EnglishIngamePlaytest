monster("Aggressive Lava", {
	health = 5000, experience = 0, speed = 75,
	outfit = { look = 1041 },
	race = "undead",
	corpse = 9050,
	pushes_creatures = false,

	avoids = { "energy", "poison" },

	resists = { fire = 100 },
	absorbs = { fire = 100 },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ "aggressivelavawave", damage = { 0, 650 }, chance = 30 },
	},

	armor = 30, defense = 30,
})
