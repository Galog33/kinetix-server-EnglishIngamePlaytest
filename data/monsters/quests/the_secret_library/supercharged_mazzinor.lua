monster("Supercharged Mazzinor", {
	description = "Supercharged Mazzinor",
	health = 300000, experience = 0, speed = 60,
	outfit = { look = 979 },
	race = "undead",
	corpse = 22495,
	reward_boss = true, pushes_creatures = false,

	retarget = { every = 5, chance = 20 },
	prefers = {},
	steady = 95,

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
	},

	armor = 40, defense = 40,
})
