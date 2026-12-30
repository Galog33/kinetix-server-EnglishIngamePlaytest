monster("Memory of a Lizard", {
	health = 3520, experience = 1450, speed = 119,
	outfit = { look = 337 },
	corpse = 10355,
	pushes_creatures = false,

	prefers = { nearest = 100 },

	loot = {
		{ "gold coin", chance = 97, count = 100 },
		{ "strong health potion", chance = 11.925 },
		{ "great health potion", chance = 7.07 },
		{ 37531, chance = 5.155 }, -- candy floss
		{ "platinum coin", chance = 5.11 },
		{ "bunch of ripe rice", chance = 4.95 },
		{ "small emerald", chance = 2.52, count = 4 },
		{ "special fx box", chance = 1.5 },
		{ "tower shield", chance = 1.04 },
		{ "zaoan legs", chance = 0.72 },
		{ "zaoan shoes", chance = 0.353 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 110 } },
	},

	armor = 35, defense = 35, mitigation = 2.07,
	defenses = {
		{ heals = { 25, 75 }, chance = 10, effect = "green magic" },
	},
})
