monster("Memory of a Dwarf", {
	health = 3730, experience = 1460, speed = 103,
	outfit = { look = 70 },
	corpse = 6013,

	prefers = { nearest = 70, most_harmful = 20, random = 10 },

	loot = {
		{ "white mushroom", chance = 55, count = 2 },
		{ "gold coin", chance = 40, count = 30 },
		{ "scale armor", chance = 9.2 },
		{ "battle shield", chance = 6 },
		{ "glacier mask", chance = 4.37 },
		{ "battle hammer", chance = 4 },
		{ "double axe", chance = 3.09 },
		{ 3098, chance = 2.91 }, -- ring of healing
		{ "steel helmet", chance = 1.6 },
		{ "magma boots", chance = 1.55 },
		{ "health potion", chance = 0.38 },
		{ 12600, chance = 0.28 }, -- coal
		{ 3092, chance = 0.19 }, -- axe ring
		{ "small amethyst", chance = 0.14 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 140 } },
	},

	armor = 30, defense = 30, mitigation = 1.75,
})
