monster("Cockroach", {
	health = 1, experience = 0, speed = 90,
	outfit = { look = 284 },
	race = "venom",
	corpse = 7763,
	illusionable = true, pushable = true, hostile = false, pushes_items = false, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	distance = 5, flees_below = 1, steady = 50,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "cockroach leg" },
	},

	armor = 10, defense = 5, mitigation = 0.01,
})
