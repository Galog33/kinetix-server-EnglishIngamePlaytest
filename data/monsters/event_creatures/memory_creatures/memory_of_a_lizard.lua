monster("Memory of a Lizard", {
	health = 3520, experience = 1450, speed = 119,
	outfit = { look = 337 },
	corpse = 10355,
	pushes_creatures = false,

	prefers = { nearest = 100 },

	loot = {
		{ "gold coin", chance = 32, count = 100 },
		{ "small emerald", chance = 2.52, count = 4 },
		{ "tower shield", chance = 1.04 },
		{ "lizard leather", chance = 1 },
		{ "lizard scale", chance = 0.97 },
		{ "strong health potion", chance = 11.925 },
		{ "great health potion", chance = 7.07 },
		{ "red lantern", chance = 1.22 },
		{ "bunch of ripe rice", chance = 4.95 },
		{ "zaoan legs", chance = 0.72 },
		{ "special fx box", chance = 1.5 },
		{ 37531, chance = 5.155 }, -- candy floss
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 110 } },
	},

	armor = 35, defense = 35, mitigation = 1.3,
	defenses = {
		{ heals = { 25, 75 }, chance = 10, effect = "green magic" },
	},
})
