monster("Brutus Bloodbeard", {
	description = "Brutus Bloodbeard",
	health = 1555, experience = 795, speed = 120,
	outfit = { look = 98 },
	corpse = 18197,
	reward_boss = true,

	retarget = false,

	loot = {
		{ 6099 }, -- brutus bloodbeard's hat
		{ 3031, count = 200 }, -- gold coin
		{ 3114, chance = 75, count = 2 }, -- skull
		{ 3267, chance = 25 }, -- dagger
		{ 3370, chance = 25 }, -- knight armor
		{ 3577, chance = 25 }, -- meat
		{ 3357, chance = 25 }, -- plate armor
	},

	resists = { energy = -1, ice = -1, holy = 1 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 175 } },
		{ element = "physical", damage = { 0, 175 }, chance = 20, range = 7, missile = "throwing star" },
		{ drunk = 5, chance = 10, length = 3, spread = 2, effect = "poff" },
	},

	armor = 35, defense = 50, mitigation = 1.2,
})
