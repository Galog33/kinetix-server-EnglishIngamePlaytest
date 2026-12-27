monster("Old Wasp", {
	name = "Wasp",
	health = 35, experience = 24, speed = 160,
	outfit = { look = 923 },
	race = "venom",
	corpse = 5989,
	pushable = true, pushes_items = false, pushes_creatures = false,

	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "Bssssss" },

	loot = {
		{ "honeycomb", chance = 3 },
	},

	resists = { earth = 100, fire = -10 },

	attacks = {
		{ "melee", damage = { 0, 20 }, every = 1.5, over_time = { condition = "poison", total = 20, every = 4 } },
	},

	armor = 10, defense = 10,
})
