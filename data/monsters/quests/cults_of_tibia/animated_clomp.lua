monster("Animated Clomp", {
	health = 900, experience = 475, speed = 0,
	outfit = { look = 860 },
	corpse = 22742,

	flees_below = 300,

	loot = {
		{ 3031, chance = 92, count = 130 }, -- gold coin
		{ 22186, chance = 2.2 }, -- raw meat
		{ 5925, chance = 1.2, count = 2 }, -- hardened bone
		{ 10307, chance = 0.9 }, -- thick fur
		{ 3443, chance = 0.4 }, -- tusk shield
		{ 7432, chance = 0.2 }, -- furry club
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 40, 289 }, over_time = { condition = "fire", total = 6, every = 9 } },
	},

	armor = 20, defense = 20,
	defenses = {
		{ heals = { 80, 95 }, chance = 10, effect = "blue magic" },
	},
})
