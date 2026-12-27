monster("Wild Dog", {
	health = 20, experience = 0, speed = 100,
	outfit = { look = 32, head = 20, body = 30, legs = 40, feet = 50 },
	corpse = 5971,
	pushable = true, hostile = false, pushes_items = false, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 20,
	avoids = { "fire", "energy", "poison" },

	says = { "Wuff wuff" },

	resists = { physical = 100 },

	attacks = {
		{ "melee", damage = 0 },
	},

	armor = 1, defense = 2,
})
