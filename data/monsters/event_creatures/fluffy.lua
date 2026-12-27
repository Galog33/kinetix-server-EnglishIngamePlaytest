monster("Fluffy", {
	description = "Fluffy",
	health = 4500, experience = 3550, speed = 155,
	outfit = { look = 240 },
	corpse = 6331,
	reward_boss = true,

	retarget = { every = 5, chance = 8 },

	says = { "Wooof!" },

	loot = {
		{ 3031, count = 100 }, -- gold coin
		{ 3031, count = 20 }, -- gold coin
		{ 5944, chance = 5.555 }, -- soul orb
		{ 6570, chance = 5.538, count = 4 }, -- surprise bag
		{ 6571, chance = 1.538 }, -- surprise bag
		{ 3582, chance = 50, count = 8 }, -- ham
		{ 3115, chance = 25 }, -- bone
		{ 6499, chance = 7.2 }, -- demonic essence
		{ 3318, chance = 2.857 }, -- knight axe
		{ 3271, chance = 2.5 }, -- spike sword
		{ 6558, chance = 8.888 }, -- flask of demonic blood
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 98, attack = 120 },
		{ element = "energy", damage = { 100, 200 }, every = 1.5, length = 8, spread = 3, effect = "energy loss" },
		{ element = "earth", damage = { 120, 300 }, every = 1, length = 8, spread = 3, effect = "poison area" },
		{ element = "physical", damage = { 105, 235 }, every = 1, chance = 25, range = 7, missile = "sudden death" },
		{ element = "earth", damage = { 135, 255 }, every = 1, chance = 20, range = 7, radius = 6, effect = "energy loss" },
	},

	armor = 25, defense = 35, mitigation = 2.25,
})
