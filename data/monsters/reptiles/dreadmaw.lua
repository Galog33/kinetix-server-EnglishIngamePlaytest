monster("Dreadmaw", {
	health = 2000, experience = 1500, speed = 95,
	outfit = { look = 358 },
	corpse = 10221,
	reward_boss = true,

	boss = { number = 639, rank = "nemesis" },

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 10,

	loot = {
		{ "gold coin", chance = 99.99, count = 10 },
		{ "gold ingot", chance = 99.99 },
		{ "ham", chance = 50 },
		{ "piece of crocodile leather", chance = 99.99 },
	},

	resists = { energy = -5, earth = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
	},

	armor = 15, defense = 15,
})
