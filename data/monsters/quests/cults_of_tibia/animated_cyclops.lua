monster("Animated Cyclops", {
	health = 260, experience = 150, speed = 100,
	outfit = { look = 22 },
	corpse = 5962,

	loot = {
		{ 3012, chance = 0.19 }, -- wolf tooth chain
		{ "gold coin", chance = 82, count = 47 },
		{ 3093, chance = 0.09 }, -- club ring
		{ "halberd", chance = 1.003 },
		{ "short sword", chance = 8 },
		{ "dark helmet", chance = 0.22 },
		{ "plate shield", chance = 2.5 },
		{ "battle shield", chance = 1.4 },
		{ "meat", chance = 30.07 },
		{ 7398, chance = 0.08 }, -- cyclops trophy
		{ "health potion", chance = 0.21 },
		{ "cyclops toe", chance = 4.93 },
		{ 23986, chance = 1 }, -- heavy old tome
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 105 } },
	},

	armor = 20, defense = 20,
})
