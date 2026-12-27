monster("Time Keeper", {
	health = 1000, experience = 0, speed = 80,
	outfit = { look = 560 },
	race = "undead",
	pushes_creatures = false,

	retarget = { every = 5, chance = 8 },
	distance = 4,

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 113 } },
		{ element = "life drain", damage = { 4, 6 }, chance = 17, range = 7, effect = "yalahari ghost", missile = "sudden death" },
		{ "white shade paralyze", chance = 18 },
	},

	armor = 11, defense = 10, mitigation = 0.49,
})
