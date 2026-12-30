monster("Lost Gnome", {
	health = 10000, experience = 0, speed = 100,
	outfit = { look = 493, head = 10, body = 32, legs = 15, feet = 7 },
	pushable = true, pushes_items = false, pushes_creatures = false,

	retarget = { every = 5, chance = 8 },
	steady = 95,

	says = { "Are we there yet?", "Think I saw a nice gem back there, I need to..." },

	loot = {
		{ "gold coin", chance = 10, count = 2 },
		{ "heavy old tome", chance = 10, count = 2 },
		{ 2920, chance = 8.57 }, -- torch
	},

	resists = { death = 100 },
	immune = { "paralysis" },

	armor = 45, defense = 33,
})
