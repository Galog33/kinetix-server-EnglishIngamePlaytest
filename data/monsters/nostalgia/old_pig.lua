monster("Old Pig", {
	name = "Pig",
	health = 25, experience = 0, speed = 57,
	outfit = { look = 921 },
	corpse = 6000,
	pushable = true, hostile = false, pushes_items = false, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 25,
	avoids = { "fire", "energy", "poison" },

	says = { "Oink oink", "Oink" },

	loot = {
		{ "meat", chance = 64, count = 4 },
		{ "pig foot", chance = 0.95 },
	},

	armor = 10, defense = 5,
})
