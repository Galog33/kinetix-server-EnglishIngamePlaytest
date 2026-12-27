monster("Dawnfly", {
	health = 90, experience = 35, speed = 100,
	outfit = { look = 528 },
	race = "venom",
	corpse = 21454,
	pushable = true, pushes_creatures = false,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 21470, chance = 21.36, count = 16 }, -- simple arrow
		{ 3379, chance = 4.14 }, -- doublet
		{ 17458, chance = 11.94 }, -- damselfly wing
		{ 17463, chance = 10.13 }, -- damselfly eye
		{ 50166, chance = 3.14 }, -- simple jo staff
		{ 3031, count = 12 }, -- gold coin
		{ 266, chance = 3.63 }, -- health potion
		{ 268, chance = 3.8 }, -- mana potion
		{ 3448, chance = 14.5, count = 8 }, -- poison arrow
	},

	resists = { fire = -10 },

	attacks = {
		{ "melee", skill = 10, attack = 16, over_time = { condition = "poison", total = 8, every = 4 } },
		{ element = "earth", damage = { 4, 8 }, chance = 9, range = 7, missile = "poison arrow" },
	},

	armor = 3, defense = 2, mitigation = 0.25,
	defenses = {
		{ hastens = { by = 0.238, lasts = 5 }, chance = 11, effect = "red magic" },
	},
})
