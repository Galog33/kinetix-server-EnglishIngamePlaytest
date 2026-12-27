monster("Memory of a Yalahari", {
	health = 3540, experience = 1640, speed = 100,
	outfit = { look = 309 },
	corpse = 18269,
	pushes_creatures = false,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	loot = {
		{ "platinum coin", chance = 15, count = 3 },
		{ 37531, chance = 5.155 }, -- candy floss
		{ "bottle of champagne", chance = 7.28 },
		{ "special fx box", chance = 1.5 },
		{ "violet crystal shard", chance = 5 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 160 } },
	},

	mitigation = 1.3,
})
