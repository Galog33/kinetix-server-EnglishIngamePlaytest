monster("Animated Skunk", {
	health = 20, experience = 3, speed = 60,
	outfit = { look = 106 },
	corpse = 6035,
	pushes_creatures = false,

	retarget = false,
	flees_below = 8,

	loot = {
		{ "bulb of garlic", chance = 4.91 },
		{ "skunk tail", chance = 0.92 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 5 } },
		{ element = "earth", damage = { 1, 3 }, chance = 10, range = 1 },
	},

	armor = 5, defense = 5,
})
