monster("Baron Brute", {
	description = "Baron Brute",
	health = 5025, experience = 3000, speed = 145,
	outfit = { look = 2 },
	corpse = 6008,

	retarget = { every = 2, chance = 10 },

	says = { "Mash'n!" },

	resists = { fire = 80 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 474 } },
	},

	armor = 22, defense = 35,
})
