monster("Melting Frozen Horror", {
	health = 70000, experience = 65000, speed = 120,
	outfit = { look = 261 },
	race = "undead",
	corpse = 7282,
	reward_boss = true, pushes_creatures = false,

	boss = { number = 1336, rank = "archfoe" },

	retarget = { every = 2, chance = 5 },
	events = { "ForgottenKnowledgeBossDeath", "MeltingDeath" },

	says = { "Chrrrrrk! Chrrrk!" },

	loot = {
		{ 3031, count = 100 }, -- gold coin
		{ 3031, count = 11 }, -- gold coin
		{ 9661, chance = 14.111 }, -- frosty heart
		{ 7441, chance = 5.1 }, -- ice cube
		{ 3284, chance = 0.32 }, -- ice rapier
		{ 7449, chance = 0.58 }, -- crystal sword
		{ 3028, chance = 0.73 }, -- small diamond
		{ 16120, chance = 9.66, count = 5 }, -- violet crystal shard
		{ 3041, chance = 5 }, -- blue gem
		{ 7643, chance = 19.5, count = 3 }, -- ultimate health potion
		{ 16121, chance = 9.66, count = 5 }, -- green crystal shard
		{ 7459, chance = 9.66 }, -- pair of earmuffs
		{ 23516, chance = 9.66 }, -- instable proto matter
		{ 3333, chance = 9.66 }, -- crystal mace
		{ 16160, chance = 9.66 }, -- crystalline sword
		{ 16175, chance = 0.2 }, -- shiny blade
		{ 14247, chance = 0.2 }, -- ornate crossbow
		{ 8059, chance = 0.5 }, -- frozen plate
		{ 24958, chance = 0.5, unique = true }, -- part of a rune
		{ 19363, chance = 0.2 }, -- runic ice shield
		{ 22721 }, -- gold token
		{ 22516 }, -- silver token
		{ "spark sphere" },
	},

	resists = { physical = 1, energy = -5, fire = -15, death = -1 },
	absorbs = { ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 70, 300 } },
		{ "hirintror freeze", chance = 15 },
		{ element = "ice", damage = { 750, 1050 }, chance = 15, range = 7, radius = 3, effect = "blocked hit", missile = "ice", aim = "target" },
		{ "ice golem paralyze", chance = 11 },
		{ "hirintror skill reducer", chance = 10 },
	},

	armor = 60, defense = 60,
	defenses = {
		{ heals = 0, chance = 20, radius = 7, effect = "blocked hit" },
	},
})
