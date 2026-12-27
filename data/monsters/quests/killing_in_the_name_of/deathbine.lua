monster("Deathbine", {
	description = "Deathbine",
	health = 525, experience = 340, speed = 120,
	outfit = { look = 120 },
	race = "venom",
	corpse = 6047,
	reward_boss = true,

	retarget = { every = 5, chance = 8 },
	avoids = { "fire", "energy" },

	loot = {
		{ 10300 }, -- carniphila seeds
		{ 3035, count = 5 }, -- platinum coin
		{ 3740 }, -- shadow herb
		{ 3032, count = 4 }, -- small emerald
		{ 3728, chance = 50 }, -- dark mushroom
		{ 647, chance = 50 }, -- seeds
		{ 814, chance = 50 }, -- terra amulet
		{ 813, chance = 50 }, -- terra boots
		{ 8084, chance = 50 }, -- springsprout rod
		{ 5014, chance = 5.555 }, -- mandrake
		{ 12320, chance = 2.854 }, -- sweet smelling bait
	},

	resists = { energy = 10, earth = 100, fire = -20, ice = 35 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 30, attack = 100, over_time = { condition = "poison", total = 5, every = 4 } },
		{ element = "earth", damage = { 60, 90 }, every = 1, chance = 25, range = 7, effect = "poison hit", missile = "poison" },
		{ slows = { by = 0.85, lasts = 30 }, every = 1, chance = 34, range = 7, effect = "poison hit", missile = "poison" },
		{ element = "earth", damage = { 40, 130 }, every = 1, chance = 12, radius = 3, effect = "poison area" },
	},

	armor = 26, defense = 10, mitigation = 0.61,
})
