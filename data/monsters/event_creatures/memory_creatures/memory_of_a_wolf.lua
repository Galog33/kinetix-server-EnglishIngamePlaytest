monster("Memory of a Wolf", {
	health = 3640, experience = 1640, speed = 82,
	outfit = { look = 918 },
	corpse = 5968,
	pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 8,

	loot = {
		{ "gold coin", chance = 84.8, count = 115 },
		{ "meat", chance = 36.2, count = 4 },
		{ "small sapphire", chance = 8.57 },
		{ "small diamond", chance = 1.9 },
		{ "green gem", chance = 1.9 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 70 } },
	},

	armor = 5, defense = 5, mitigation = 1.91,
})
