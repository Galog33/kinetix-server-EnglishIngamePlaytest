monster("Cart Packed with Gold", {
	health = 10000, experience = 0, speed = 0,
	outfit = { look = 1175 },
	corpse = 31258,
	light = { level = 4, color = 206 },
	hostile = false,

	prefers = { nearest = 100 },

	loot = {
		{ "Small Diamond" },
		{ "ultimate health potion", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "terra rod", chance = 7.8 }, -- ASSUMED(15.40): the chance
		{ "stone skin amulet", chance = 2.3 }, -- ASSUMED(15.40): the chance
	},

	resists = { death = 100 },
	immune = { "paralysis", "invisibility" },

	armor = 25, defense = 25,
})
