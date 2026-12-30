monster("Memory of a Yalahari", {
	health = 3540, experience = 1640, speed = 100,
	outfit = { look = 309 },
	corpse = 18269,
	pushes_creatures = false,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	loot = {
		{ "platinum coin", chance = 83.2, count = 3 },
		{ "bottle of champagne", chance = 2.14 },
		{ "violet gem", chance = 1.95 },
		{ "special fx box", chance = 1.5 },
		{ 3040, chance = 1.05 }, -- gold nugget
		{ "green gem", chance = 0.78 },
		{ "violet crystal shard", chance = 0.585 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 160 } },
	},

	mitigation = 2.07,
})
