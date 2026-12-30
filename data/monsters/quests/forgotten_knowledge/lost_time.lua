monster("Lost Time", {
	description = "lost time",
	health = 2000, experience = 0, speed = 80,
	outfit = { item = 24963 },
	race = "undead",

	retarget = { every = 5, chance = 8 },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 50, attack = 25 },
		{ "white shade paralyze", chance = 18 },
	},

	armor = 10, defense = 10, mitigation = 0.8,
})
