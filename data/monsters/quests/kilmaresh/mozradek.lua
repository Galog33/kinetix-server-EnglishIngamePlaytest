monster("Mozradek", {
	description = "Mozradek",
	health = 28000, experience = 21000, speed = 105,
	outfit = { look = 240 },
	race = "fire",
	corpse = 12838,
	light = { level = 3, color = 206 },
	reward_boss = true,

	boss = { number = 1829, rank = "bane" },

	flees_below = 10, steady = 100,

	loot = {
		{ 3039, chance = 84.7 }, -- red gem
		{ 31369, chance = 9 }, -- gryphon mask
		{ "golden mask", chance = 7.66 },
		{ "sea horse figurine", chance = 6 },
		{ 31557, chance = 3.5 }, -- blister ring
		{ "winged boots", chance = 0.633 },
		{ 30403, chance = 0.403 }, -- enchanted theurgic amulet
	},

	resists = { energy = 10, fire = 100, ice = -30, death = 25 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 600 } },
		{ element = "fire", damage = { 400, 550 }, chance = 20, radius = 4, effect = "fire area" },
		{ element = "death", damage = { 450, 666 }, chance = 16, range = 7, radius = 3, effect = "death area", missile = "sudden death", aim = "target" },
		{ element = "fire", damage = { 450, 600 }, chance = 14, range = 7, radius = 1, effect = "explosion hit", missile = "fire", aim = "target" },
	},

	armor = 84, defense = 84,
})
