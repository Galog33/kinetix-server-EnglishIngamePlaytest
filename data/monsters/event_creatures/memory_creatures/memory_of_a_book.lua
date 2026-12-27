monster("Memory of a Book", {
	health = 3670, experience = 1770, speed = 120,
	outfit = { look = 1060 },
	race = "undead",
	corpse = 28586,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	loot = {
		{ "gold coin", chance = 76, count = 92 },
		{ 3130, chance = 8.3 }, -- twigs
		{ "green crystal fragment", chance = 7 },
		{ "great spirit potion", chance = 26.4 },
		{ "ultimate health potion", chance = 15.39 },
		{ "bottle of champagne", chance = 8.3 },
		{ "green crystal shard", chance = 7.2 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ element = "ice", damage = { 50, 150 }, every = 1, chance = 15, range = 7, missile = "ice" },
	},

	armor = 45, defense = 45, mitigation = 1.2,
})
