monster("Zomba", {
	description = "Zomba",
	health = 300, experience = 300, speed = 90,
	outfit = { look = 570 },
	corpse = 19103,
	illusionable = true, reward_boss = true, pushes_creatures = false,

	boss = { number = 956, rank = "nemesis" },

	retarget = { every = 5, chance = 8 },
	flees_below = 10,
	avoids = { "fire", "energy", "poison" },

	says = { "Groarrrr! Rwarrrr!" },

	loot = {
		{ 3031, count = 25 }, -- gold coin
		{ 9691, count = 2 }, -- lion's mane
		{ 3582, chance = 26, count = 2 }, -- ham. ASSUMED(15.40): the chance
		{ "meat", chance = 25, count = 4 }, -- ASSUMED(15.40): the chance
		{ 3035, chance = 25 }, -- platinum coin
		{ 3052, chance = 12.5 }, -- life ring
		{ "silver raid token", chance = 4 }, -- ASSUMED(15.40): the chance
		{ "protection amulet", chance = 2.3 }, -- ASSUMED(15.40): the chance
		{ "guardian shield", chance = 1.4 }, -- ASSUMED(15.40): the chance
	},

	resists = { earth = 40, ice = -15, holy = 20, death = -8 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", skill = 30, attack = 20 },
	},

	armor = 6, defense = 13, mitigation = 0.64,
})
