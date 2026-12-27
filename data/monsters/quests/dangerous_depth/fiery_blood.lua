monster("Fiery Blood", {
	health = 25000, experience = 0, speed = 75,
	outfit = { look = 49 },
	race = "undead",
	corpse = 8136,
	pushable = true, pushes_creatures = false,

	avoids = { "energy", "poison" },

	resists = { fire = 100, death = 100 },

	attacks = {
		{ "melee", damage = { 0, 250 } },
		{ "aggressivelavawave", damage = { 0, 500 }, chance = 30 },
		{ leaves = "fire field", chance = 25, range = 7, radius = 3, missile = "fire", aim = "target" },
	},

	armor = 30, defense = 30,
})
