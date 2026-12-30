monster("Memory of an Ogre", {
	health = 3570, experience = 1680, speed = 102,
	outfit = { look = 857 },
	corpse = 22143,

	loot = {
		{ "gold coin", count = 121 },
		{ "meat", chance = 29.6 },
		{ "strong health potion", chance = 18.83, count = 2 },
		{ "small stone", chance = 13.89, count = 3 },
		{ "onyx chip", chance = 9.8 },
		{ "small ruby", chance = 7.43, count = 2 },
		{ "cookie", chance = 6.5 },
		{ 37531, chance = 5.155 }, -- candy floss
		{ "opal", chance = 5.155 },
		{ 3050, chance = 5.07 }, -- power ring
		{ "pot", chance = 1.08 },
		{ 3093, chance = 0.81 }, -- club ring
		{ "special fx box", chance = 0.722 },
		{ "bottle of champagne", chance = 0.6 },
		{ "white pearl", chance = 0.53 },
		{ "bonebreaker", chance = 0.4 },
		{ "rusted helmet", chance = 0.361 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 110 }, over_time = { condition = "fire", total = 6, every = 9 } },
		{ element = "fire", damage = { 70, 100 }, chance = 15, range = 7, missile = "poison" },
		{ drunk = 10, chance = 10, range = 7, effect = "teleport", missile = "energy" },
	},

	armor = 20, defense = 20, mitigation = 2.07,
	defenses = {
		{ heals = { 80, 95 }, chance = 10, effect = "blue magic" },
	},
})
