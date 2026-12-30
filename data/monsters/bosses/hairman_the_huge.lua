monster("Hairman the Huge", {
	description = "Hairman the Huge",
	health = 600, experience = 335, speed = 115,
	outfit = { look = 116 },
	corpse = 6043,
	reward_boss = true,

	boss = { number = 425, rank = "nemesis" },

	retarget = { every = 5, chance = 14 },

	says = { "Hugah!", "Huaauaauaauaa!", "Ungh! Ungh!" },

	loot = {
		{ "gold coin", count = 60 },
		{ 3093, chance = 25 }, -- club ring
		{ "banana", chance = 25 },
		{ "plate armor", chance = 5.1 }, -- ASSUMED(15.40): the chance
		{ "protection amulet", chance = 2.3 }, -- ASSUMED(15.40): the chance
		{ 3050, chance = 2.2 }, -- power ring. ASSUMED(15.40): the chance
		{ "ape fur", chance = 1 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 1, energy = 20, earth = 20, fire = 25, ice = -1, death = -1 },

	attacks = {
		{ "melee", skill = 45, attack = 40 },
	},

	armor = 20, defense = 25,
	defenses = {
		{ hastens = { by = 0.26, lasts = 3 }, every = 1, chance = 7, effect = "red magic" },
	},
})
