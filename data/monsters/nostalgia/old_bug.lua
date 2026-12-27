monster("Old Bug", {
	name = "Bug",
	health = 29, experience = 18, speed = 80,
	outfit = { look = 920 },
	race = "venom",
	corpse = 5990,
	pushable = true, pushes_items = false, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "gold coin", chance = 51.17, count = 6 },
		{ "cherry", chance = 2.59, count = 2 },
	},

	resists = { fire = -10 },

	attacks = {
		{ "melee", damage = { 0, 23 } },
	},

	armor = 5, defense = 5,
})
