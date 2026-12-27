monster("Memory of a Pirate", {
	health = 3750, experience = 1500, speed = 109,
	outfit = { look = 97 },
	corpse = 18190,

	retarget = { every = 4, chance = 15 },
	prefers = { nearest = 100 },
	flees_below = 50,

	loot = {
		{ "gold coin", chance = 67.74, count = 98 },
		{ "worn leather boots", chance = 9.9 },
		{ "sabre", chance = 10.1 },
		{ "throwing knife", chance = 9, count = 5 },
		{ "plate armor", chance = 1.13 },
		{ "battle shield", chance = 3.85 },
		{ "pirate shirt", chance = 1.2 },
		{ 37531, chance = 5.155 }, -- candy floss
		{ "strong health potion", chance = 0.67 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 160 } },
		{ element = "physical", damage = { 0, 100 }, chance = 20, range = 4, missile = "throwing knife" },
	},

	armor = 30, defense = 30, mitigation = 1.3,
})
