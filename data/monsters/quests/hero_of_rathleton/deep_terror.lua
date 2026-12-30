monster("Deep Terror", {
	description = "Deep Terror",
	health = 100000, experience = 35000, speed = 100,
	outfit = { look = 676 },
	corpse = 21900,
	reward_boss = true,

	boss = { number = 1087, rank = "bane" },

	retarget = { every = 5, chance = 8 },

	loot = {
		{ "glooth bag" },
		{ "platinum coin", chance = 33.3 },
		{ "traditional sai", chance = 20 },
		{ "rusted armor", chance = 16.9 },
		{ "gold ingot", chance = 13 },
		{ "rusted legs", chance = 13 },
		{ 21899, chance = 10, unique = true }, -- glooth glider tubes and wires
		{ "crystalline sword", chance = 3 }, -- ASSUMED(15.40): the chance
		{ "crystal crossbow", chance = 0.56 }, -- ASSUMED(15.40): the chance
	},

	resists = { death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 130, attack = 100 },
		{ element = "physical", damage = { 200, 400 }, chance = 32, radius = 8, effect = "biting plant" },
		{ element = "earth", damage = { 300, 700 }, chance = 19, range = 7, radius = 3, effect = "biting plant", missile = "poison", aim = "target" },
		{ element = "physical", damage = { 500, 1000 }, chance = 25, length = 7, effect = "groundshaker" },
	},

	armor = 22, defense = 35,
	defenses = {
		{ heals = { 500, 1000 }, chance = 11, effect = "blue magic" },
	},
})
