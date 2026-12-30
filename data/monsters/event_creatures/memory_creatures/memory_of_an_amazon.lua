monster("Memory of an Amazon", {
	health = 3600, experience = 1480, speed = 86,
	outfit = { look = 137, head = 113, body = 120, legs = 95, feet = 115 },
	corpse = 18042,
	pushes_creatures = false,

	prefers = { nearest = 100 },
	distance = 4,

	loot = {
		{ "gold coin", chance = 80.5, count = 20 },
		{ 3114, chance = 80, count = 2 }, -- skull
		{ "dagger", chance = 59.4 },
		{ "brown bread", chance = 30 },
		{ "sabre", chance = 21.1 },
		{ "small ruby", chance = 2.01 },
		{ "special fx box", chance = 1.95 },
		{ 2920, chance = 0.781 }, -- torch
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 45 } },
		{ element = "physical", damage = { 0, 40 }, chance = 15, range = 5, missile = "throwing knife" },
	},

	armor = 10, defense = 10, mitigation = 1.75,
})
