monster("Dark Knowledge", {
	description = "Dark Knowledge",
	health = 10000, experience = 0, speed = 25,
	outfit = { look = 1061 },
	race = "undead",
	reward_boss = true,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ "melee", damage = { 0, 400 } },
		{ element = "earth", damage = { 0, 400 } },
	},

	armor = 28, defense = 33,
})
