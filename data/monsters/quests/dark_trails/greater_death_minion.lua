monster("Greater Death Minion", {
	health = 1500, experience = 0, speed = 75,
	outfit = { look = 65 },
	race = "undead",
	corpse = 6004,
	illusionable = true, pushes_creatures = false,

	resists = { death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
	},

	armor = 15, defense = 15,
})
