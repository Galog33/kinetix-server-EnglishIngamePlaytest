monster("Old Spider", {
	name = "Spider",
	health = 20, experience = 12, speed = 76,
	outfit = { look = 922 },
	race = "venom",
	corpse = 5961,
	pushable = true, pushes_items = false, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 6,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "gold coin", chance = 65.15, count = 5 },
		{ "spider fangs", chance = 0.96 },
	},

	resists = { fire = -20 },

	attacks = {
		{ "melee", damage = { 0, 9 } },
	},

	armor = 2, defense = 2,
})
