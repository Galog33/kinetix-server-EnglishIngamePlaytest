monster("Donkey", {
	health = 45, experience = 0, speed = 75,
	outfit = { look = 387 },
	corpse = 12520,
	pushable = true, hostile = false, pushes_items = false, pushes_creatures = false,

	retarget = { every = 2, chance = 20 },
	prefers = { nearest = 100 },
	distance = 4, flees_below = 25,
	avoids = { "fire", "energy", "poison" },

	says = { "Grunt!" },

	loot = {
		{ "meat", chance = 20, count = 2 },
	},

	attacks = {
		{ "melee", damage = { 0, 5 } },
	},

	armor = 2, defense = 2,
})
