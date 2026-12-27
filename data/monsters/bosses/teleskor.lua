monster("Teleskor", {
	description = "Teleskor",
	health = 80, experience = 70, speed = 75,
	outfit = { look = 298 },
	race = "undead",
	corpse = 5972,
	reward_boss = true,

	retarget = { every = 4, chance = 5 },
	avoids = { "fire", "energy", "poison" },

	says = { "Who Disturbs my slumber?", "Mourn the dead, do not hunt them!" },

	loot = {
		{ 11481 }, -- pelvis bone
		{ 3031, chance = 81, count = 79 }, -- gold coin
		{ 3286, chance = 72 }, -- mace
		{ 3367, chance = 72 }, -- viking helmet
		{ 3411, chance = 45 }, -- brass shield
		{ 2920, chance = 36 }, -- torch
		{ 3276, chance = 27 }, -- hatchet
		{ 3264, chance = 27 }, -- sword
	},

	resists = { holy = -5 },

	attacks = {
		{ "melee", damage = { 0, 30 } },
	},

	armor = 15, defense = 15,
})
