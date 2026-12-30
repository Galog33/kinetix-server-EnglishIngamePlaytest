monster("Bragrumol", {
	description = "Bragrumol",
	health = 38000, experience = 18000, speed = 110,
	outfit = { look = 856 },
	race = "fire",
	corpse = 12838,
	reward_boss = true,

	boss = { number = 1828, rank = "bane" },


	loot = {
		{ "platinum coin", count = 8 },
		{ "flaming arrow", chance = 60, count = 15 },
		{ "stone skin amulet", chance = 54 },
		{ "magma coat", chance = 48 },
		{ 3039, chance = 45, count = 15 }, -- red gem
		{ 31369, chance = 16.5 }, -- gryphon mask
		{ "sea horse figurine", chance = 6.7 },
		{ "golden mask", chance = 5.82 },
		{ 281, chance = 5.3 }, -- giant shimmering pearl. ASSUMED(15.40): the chance
		{ "underworld rod", chance = 2.2 }, -- ASSUMED(15.40): the chance
		{ 31557, chance = 0.52 }, -- blister ring
		{ 30403, chance = 0.25 }, -- enchanted theurgic amulet
		{ "winged boots", chance = 0.11 },
	},

	resists = { fire = 30, ice = -10, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 600 } },
		{ element = "death", damage = { 300, 600 }, chance = 18, range = 5, missile = "sudden death" },
		{ element = "death", damage = { 300, 600 }, chance = 22, range = 5, radius = 4, effect = "death area" },
		{ element = "fire", damage = { 300, 600 }, chance = 20, range = 5, radius = 4, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "death", damage = { 300, 600 }, chance = 12, range = 5, length = 5, spread = 3, effect = "white spark" },
	},

	armor = 84, defense = 84,
})
