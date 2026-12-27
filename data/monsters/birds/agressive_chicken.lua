monster("Agressive Chicken", {
	description = "a agressive chicken",
	health = 15000, experience = 0, speed = 64,
	outfit = { look = 111 },
	corpse = 6042,
	mana = 220, illusionable = true, pushable = true, hostile = false, pushes_items = false, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 15,
	avoids = { "fire", "energy", "poison" },

	says = { "Gokgoooook", "Cluck Cluck" },

	loot = {
		{ "meat", chance = 2.12, count = 2 },
		{ 3606, chance = 0.95 }, -- egg
		{ "worm", chance = 10, count = 3 },
		{ "chicken feather", chance = 20 },
	},

	armor = 1, defense = 5,
})
