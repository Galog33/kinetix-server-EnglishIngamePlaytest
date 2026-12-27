monster("Lesser Death Minion", {
	health = 550, experience = 0, speed = 77,
	outfit = { look = 33 },
	race = "undead",
	corpse = 5972,
	pushes_creatures = false,

	retarget = false,

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
	},

	armor = 35, defense = 34,
})
