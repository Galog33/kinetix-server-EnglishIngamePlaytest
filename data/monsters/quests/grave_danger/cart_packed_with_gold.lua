monster("Cart Packed with Gold", {
	health = 10000, experience = 0, speed = 0,
	outfit = { look = 1175 },
	corpse = 31258,
	light = { level = 4, color = 206 },
	hostile = false,

	prefers = { nearest = 100 },

	loot = {
		{ "Small Diamond" },
	},

	resists = { death = 100 },
	immune = { "paralysis", "invisibility" },

	armor = 25, defense = 25,
})
