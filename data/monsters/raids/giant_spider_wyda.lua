monster("Giant Spider Wyda", {
	name = "Giant Spider",
	health = 20, experience = 12, speed = 120,
	outfit = { look = 38 },
	race = "venom",
	corpse = 5977,
	pushable = true, pushes_items = false, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 70, weakest = 20, random = 10 },
	flees_below = 6,
	avoids = { "fire", "energy", "poison" },
	events = { "Wyda" },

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
