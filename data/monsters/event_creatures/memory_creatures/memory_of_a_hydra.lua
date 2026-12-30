monster("Memory of a Hydra", {
	health = 3550, experience = 1800, speed = 125,
	outfit = { look = 121 },
	corpse = 6048,

	flees_below = 300,

	loot = {
		{ 3582, chance = 63.5 }, -- ham
		{ "platinum coin", chance = 48, count = 3 },
		{ "gold coin", chance = 34, count = 148 },
		{ "small sapphire", chance = 5 },
		{ "cucumber", chance = 4.8 },
		{ "bottle of champagne", chance = 2.61 },
		{ "knight armor", chance = 1 },
		{ "stone skin amulet", chance = 0.9 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 170 } },
		{ slows = { by = 0.7, lasts = 15 }, chance = 25, range = 7, radius = 4, effect = "green rings", missile = "poison", aim = "target" },
		{ element = "ice", damage = { 50, 150 }, chance = 10, length = 8, spread = 3, effect = "energy loss" },
		{ element = "ice", damage = { 80, 110 }, chance = 10, missile = "small ice" },
		{ element = "earth", damage = { 66, 100 }, chance = 10, length = 8, spread = 3, effect = "biting plant" },
	},

	armor = 35, defense = 35, mitigation = 2.39,
	defenses = {
		{ heals = { 260, 407 }, chance = 25, effect = "blue magic" },
	},
})
