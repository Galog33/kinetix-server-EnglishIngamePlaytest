monster("White Pale", {
	description = "White Pale",
	health = 500, experience = 390, speed = 85,
	outfit = { look = 564 },
	corpse = 18978,
	reward_boss = true, pushes_creatures = false,

	boss = { number = 965, rank = "nemesis" },

	retarget = false,

	loot = {
		{ 19083, chance = 0.2 }, -- silver raid token
		{ 3031, chance = 80, count = 100 }, -- gold coin
		{ 3031, chance = 70, count = 100 }, -- gold coin
		{ 19359, chance = 0.5 }, -- horn
		{ 19358, chance = 0.5 }, -- albino plate
		{ 3052, chance = 1 }, -- life ring
		{ 3028, chance = 7 }, -- small diamond
		{ 3577, chance = 70, count = 4 }, -- meat
		{ 9692, chance = 70 }, -- lump of dirt
		{ 3327, chance = 70 }, -- daramian mace
		{ 10275, chance = 70 }, -- carrion worm fang
	},

	resists = { earth = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 45, attack = 40 },
		{ element = "earth", damage = { 100, 110 }, chance = 14, radius = 5, effect = "small plants" },
		-- poison
		{ over_time = { condition = "poison", total = { 200, 300 }, every = 2 }, chance = 12, radius = 3, effect = "hit area" },
		{ "white pale paralyze", chance = 11 },
	},

	armor = 8, defense = 11, mitigation = 0.87,
	defenses = {
		{ "white pale summon", chance = 12 },
	},
})
