monster("Old Wolf", {
	name = "Wolf",
	health = 25, experience = 18, speed = 82,
	outfit = { look = 918 },
	corpse = 5968,
	pushable = true, pushes_items = false, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 8,
	avoids = { "fire", "energy", "poison" },

	says = { "Yoooohhuuuu!", "Grrrrrrr" },

	loot = {
		{ "meat", chance = 55, count = 4 },
	},

	resists = { earth = 5, ice = -5, holy = 5, death = -5 },

	attacks = {
		{ "melee", damage = { 0, 20 } },
	},

	armor = 5, defense = 5,
})
