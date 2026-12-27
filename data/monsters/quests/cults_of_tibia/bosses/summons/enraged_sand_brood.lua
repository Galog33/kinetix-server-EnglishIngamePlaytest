monster("Enraged Sand Brood", {
	health = 2600, experience = 0, speed = 87,
	outfit = { look = 82 },
	race = "venom",
	corpse = 6023,
	illusionable = true, pushes_creatures = false,

	retarget = { every = 5, chance = 20 },
	steady = 95,

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 }, over_time = { condition = "poison", total = 15, every = 4 } },
	},

	armor = 10, defense = 10,
})
