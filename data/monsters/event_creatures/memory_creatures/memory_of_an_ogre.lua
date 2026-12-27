monster("Memory of an Ogre", {
	health = 3570, experience = 1680, speed = 102,
	outfit = { look = 857 },
	corpse = 22143,

	loot = {
		{ "gold coin", count = 121 },
		{ "strong health potion", chance = 18.83, count = 2 },
		{ "onyx chip", chance = 9.8 },
		{ 3050, chance = 5.07 }, -- power ring
		{ "small ruby", chance = 7.43, count = 2 },
		{ 3093, chance = 0.81 }, -- club ring
		{ "small stone", chance = 13.89, count = 3 },
		{ 37531, chance = 5.155 }, -- candy floss
		{ "white pearl", chance = 0.53 },
		{ "opal", chance = 5.155 },
		{ "bonebreaker", chance = 0.4 },
		{ "bottle of champagne", chance = 0.6 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 110 }, over_time = { condition = "fire", total = 6, every = 9 } },
		{ element = "fire", damage = { 70, 100 }, chance = 15, range = 7, missile = "poison" },
		{ drunk = 10, chance = 10, range = 7, effect = "teleport", missile = "energy" },
	},

	armor = 20, defense = 20, mitigation = 1.3,
	defenses = {
		{ heals = { 80, 95 }, chance = 10, effect = "blue magic" },
	},
})
