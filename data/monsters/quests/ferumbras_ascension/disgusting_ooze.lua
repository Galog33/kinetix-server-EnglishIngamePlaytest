monster("Disgusting Ooze", {
	health = 3650, experience = 3700, speed = 130,
	outfit = { look = 238 },
	race = "venom",
	corpse = 6532,

	retarget = { every = 5, chance = 8 },
	flees_below = 85,
	events = { "DisgustingOozeDeath" },

	loot = {
		{ 3031, count = 272 }, -- gold coin
		{ 3035, chance = 95.66, count = 6 }, -- platinum coin
		{ 6499, chance = 20.34 }, -- demonic essence
		{ 5944, chance = 20.13 }, -- soul orb
		{ 9054, chance = 14.19 }, -- glob of acid slime
		{ 9055, chance = 11.55 }, -- glob of tar
		{ 3034, chance = 5.93 }, -- talon
		{ 3032, chance = 5.4, count = 3 }, -- small emerald
		{ 3030, chance = 2.75, count = 2 }, -- small ruby
		{ 3028, chance = 2.65, count = 2 }, -- small diamond
		{ 6299, chance = 2.44 }, -- death ring
		{ 3039, chance = 1.59 }, -- red gem
		{ 3037, chance = 1.38 }, -- yellow gem
		{ 3038, chance = 0.64 }, -- green gem
		{ 3041, chance = 0.32 }, -- blue gem
	},

	resists = { fire = 15, ice = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 50, attack = 80, over_time = { condition = "poison", total = 300, every = 4 } },
		{ element = "life drain", damage = { 160, 295 }, chance = 13, range = 7, effect = "poison hit", missile = "poison" },
		{ "defiler paralyze 3", chance = 9 },
		{ "defiler paralyze 1", chance = 6 },
		{ "defiler paralyze 2", chance = 8 },
		-- poison
		{ over_time = { condition = "poison", total = { 300, 500 }, every = 2 }, chance = 10, radius = 8, effect = "poison hit" },
		-- poison
		{ over_time = { condition = "poison", total = { 400, 725 }, every = 2 }, chance = 10, length = 8, effect = "small plants" },
		{ element = "earth", damage = { 120, 170 }, chance = 14, radius = 3, effect = "poison area" },
	},

	armor = 15, defense = 15,
	defenses = {
		{ heals = { 250, 450 }, chance = 15, effect = "green magic" },
	},
})
