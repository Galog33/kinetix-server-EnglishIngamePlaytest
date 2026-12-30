monster("Grand Master Oberon", {
	description = "Grand Master Oberon",
	health = 60000, experience = 20000, speed = 115,
	outfit = { look = 1072, head = 21, body = 96, legs = 21, feet = 105, addons = 1 },
	corpse = 28625,
	reward_boss = true,

	boss = { number = 1576, rank = "archfoe" },

	prefers = { nearest = 100 },
	steady = 70,

	loot = {
		{ 28853, chance = 100 }, -- spatial warp almanac
		{ 3115, chance = 30 }, -- bone
		{ "brass shield", chance = 30 },
		{ "viking helmet", chance = 23 },
		{ "falcon battleaxe", chance = 0.5 },
		{ "falcon longsword", chance = 0.5 },
		{ "falcon mace", chance = 0.5 },
		{ "grant of arms", chance = 0.5 },
		{ "falcon bow", chance = 0.35 },
		{ 28714, chance = 0.35 }, -- falcon circlet
		{ "falcon coif", chance = 0.35 },
		{ "falcon rod", chance = 0.35 },
		{ "falcon wand", chance = 0.35 },
		{ "falcon sai", chance = 0.3 },
		{ "falcon shield", chance = 0.2 },
		{ "falcon greaves", chance = 0.2 },
		{ "falcon plate", chance = 0.2 },
		{ "heavy old tome", chance = 0.036 }, -- ASSUMED(15.40): the chance
		{ "hatchet", chance = 0.036 }, -- ASSUMED(15.40): the chance
		{ 3264, chance = 0.036 }, -- sword. ASSUMED(15.40): the chance
		{ "gold coin", chance = 0.036 }, -- ASSUMED(15.40): the chance
		{ "mace", chance = 0.036 }, -- ASSUMED(15.40): the chance
		{ "pelvis bone", chance = 0.036 }, -- ASSUMED(15.40): the chance
		{ 2920, chance = 0.036 }, -- torch. ASSUMED(15.40): the chance
	},

	resists = { physical = 10, holy = -20, death = 50 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1400 } },
		{ element = "holy", damage = { 800, 1200 }, every = 3, chance = 40, length = 8, effect = "holy area" },
		{ element = "earth", damage = { 500, 1000 }, every = 4.25, chance = 35, radius = 5, effect = "hit area" },
		{ element = "death", damage = { 500, 1000 }, every = 5, chance = 37, range = 7, effect = "death area", missile = "sudden death" },
	},

	armor = 82, defense = 60,
	defenses = {
		{ hastens = { by = 0.18, lasts = 4 }, every = 1, chance = 10, effect = "poff" },
	},
})
