monster("Tiquandas Revenge", {
	description = "Tiquandas Revenge",
	health = 1800, experience = 2635, speed = 220,
	outfit = { look = 120 },
	race = "venom",
	corpse = 6047,
	reward_boss = true,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 70, most_harmful = 30 },
	flees_below = 400,

	loot = {
		{ 3031, chance = 87.25, count = 110 }, -- gold coin
		{ 3577, chance = 70.25, count = 50 }, -- meat
		{ 3582, chance = 38.25, count = 8 }, -- ham
		{ 3728, chance = 21.25, count = 6 }, -- dark mushroom
		{ 3028, chance = 0.1 }, -- small diamond
		{ 647, count = 3 }, -- seeds
		{ 12311, chance = 12.75 }, -- carrot on a stick
		{ 5014 }, -- mandrake
	},

	resists = { physical = 1, earth = 100, fire = -1, ice = 1, death = 1 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 70, attack = 40, over_time = { condition = "poison", total = 95, every = 4 } },
		{ element = "earth", damage = { 60, 200 }, every = 1, chance = 25, range = 7, effect = "poison hit", missile = "poison" },
		{ slows = { by = 0.85, lasts = 30 }, every = 1, chance = 34, range = 7, effect = "poison hit", missile = "poison" },
		{ element = "earth", damage = { 40, 130 }, every = 1, chance = 12, radius = 3, effect = "poison area" },
	},

	armor = 30, defense = 31, mitigation = 2.52,
	defenses = {
		{ "ultimate healing", damage = { 600, 800 }, every = 1.2, chance = 35 },
	},
})
