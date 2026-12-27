monster("Fleshslicer", {
	description = "Fleshslicer",
	health = 5700, experience = 5500, speed = 280,
	outfit = { look = 457 },
	corpse = 13870,
	reward_boss = true,

	boss = { number = 858, rank = "bane" },

	retarget = { every = 2, chance = 50 },
	steady = 95,
	avoids = { "fire", "energy" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 99 } },
	},

	armor = 12, defense = 20,
})
