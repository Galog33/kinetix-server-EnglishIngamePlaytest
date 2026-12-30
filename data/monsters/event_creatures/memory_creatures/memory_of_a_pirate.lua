monster("Memory of a Pirate", {
	health = 3750, experience = 1500, speed = 109,
	outfit = { look = 97 },
	corpse = 18190,

	retarget = { every = 4, chance = 15 },
	prefers = { nearest = 100 },
	flees_below = 50,

	loot = {
		{ "gold coin", chance = 41.5, count = 98 },
		{ "small ruby", chance = 13.8 },
		{ "sabre", chance = 10.1 },
		{ "small emerald", chance = 10 },
		{ "worn leather boots", chance = 9.9 },
		{ "throwing knife", chance = 9, count = 5 },
		{ "strong health potion", chance = 8.27 },
		{ 2920, chance = 7.12 }, -- torch
		{ 37531, chance = 5.155 }, -- candy floss
		{ "battle shield", chance = 3.85 },
		{ "bottle of champagne", chance = 1.35 },
		{ "pirate backpack", chance = 1.29 },
		{ "pirate shirt", chance = 1.2 },
		{ 5792, chance = 1.15 }, -- die
		{ "rum flask", chance = 1.13 },
		{ "plate armor", chance = 1.13 },
		{ 5090, chance = 0.577 }, -- treasure map
		{ "special fx box", chance = 0.385 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 160 } },
		{ element = "physical", damage = { 0, 100 }, chance = 20, range = 4, missile = "throwing knife" },
	},

	armor = 30, defense = 30, mitigation = 2.07,
})
