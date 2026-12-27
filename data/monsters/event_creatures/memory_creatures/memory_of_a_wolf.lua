monster("Memory of a Wolf", {
	health = 3640, experience = 1640, speed = 82,
	outfit = { look = 918 },
	corpse = 5968,
	pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 8,

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 70 } },
	},

	armor = 5, defense = 5, mitigation = 1.2,
})
