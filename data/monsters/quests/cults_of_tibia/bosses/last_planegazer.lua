monster("Last Planegazer", {
	description = "Last Planegazer",
	health = 50000, experience = 10000, speed = 125,
	outfit = { look = 1044 },
	corpse = 27613,
	reward_boss = true, pushes_creatures = false,

	retarget = false,
	avoids = { "fire", "energy" },

	loot = {
		{ 27511 }, -- the cube. ASSUMED(15.40): the chance
		{ 3031, chance = 65.7, count = 15 }, -- gold coin
		{ 3410, chance = 20 }, -- plate shield
		{ 3286, chance = 12.9 }, -- mace
		{ 3358, chance = 10 }, -- chain armor
		{ 3354, chance = 7.8 }, -- brass helmet
		{ 3264, chance = 5 }, -- sword
		{ 3577, chance = 5 }, -- meat
		{ 3274, chance = 4 }, -- axe
		{ 11472, chance = 2, count = 2 }, -- minotaur horn
		{ 5878, chance = 0.98 }, -- minotaur leather
		{ 3457, chance = 0.31 }, -- shovel
		{ 3056, chance = 0.12 }, -- bronze amulet
	},

	resists = { energy = 45, earth = 100, fire = 35, ice = 40, death = 70 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 45 } },
	},

	armor = 10, defense = 15,
})
