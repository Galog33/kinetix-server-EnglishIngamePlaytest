monster("Weakened Demon", {
	health = 5, experience = 0, speed = 200,
	outfit = { look = 12, head = 92, legs = 95, feet = 100 },
	reward_boss = true,

	retarget = { every = 5, chance = 15 },
	steady = 85,

	shouts = { "UH?" },

	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = 0 },
	},

	armor = 2, defense = 2,
	defenses = {
		{ invisible = 10, chance = 20, effect = "blue magic" },
	},
})
