monster("The Lord of the Lice", {
	description = "The Lord of the Lice",
	health = 80000, experience = 0, speed = 115,
	outfit = { look = 305 },
	corpse = 8957,
	reward_boss = true,

	boss = { number = 1179, rank = "bane" },

	retarget = { every = 5, chance = 8 },

	says = {
		"Feel the fever!",
		"Feeling queasy? Heeheehee!",
		"Swarm forth, minions!",
		"Pox upon you!",
		"Take your breath away!",
	},

	loot = {
		{ "great spirit potion" },
		{ 3031, count = 170 }, -- gold coin
		{ 9668 }, -- mutated rat tail
		{ 3098 }, -- ring of healing
		{ 3035, chance = 94.83, count = 10 }, -- platinum coin
		{ 7643, chance = 94.83, count = 10 }, -- ultimate health potion
		{ 238, chance = 94.83, count = 10 }, -- great mana potion
		{ 239, chance = 94.83, count = 10 }, -- great health potion
		{ 3052, chance = 39.4 }, -- life ring
		{ "small amethyst", chance = 25.8 },
		{ "small emerald", chance = 24.2 },
		{ "small topaz", chance = 20.3 },
		{ "small ruby", chance = 19.1 },
		{ 811, chance = 4.15 }, -- terra mantle
		{ 3326, chance = 3.92 }, -- epee
	},

	resists = { death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 100, attack = 100, over_time = { condition = "poison", total = 100, every = 4 } },
		{ element = "earth", damage = { 120, 310 }, chance = 30, range = 7, effect = "poison area", missile = "poison" },
		-- poison
		{ over_time = { condition = "poison", total = { 1000, 1800 }, every = 2 }, chance = 22, length = 8, spread = 3, effect = "poison area" },
		-- poison
		{ over_time = { condition = "poison", total = 80, every = 2 }, chance = 15, radius = 3, effect = "poison area" },
		{ element = "life drain", damage = { 300, 420 }, chance = 25, range = 7, radius = 7, effect = "red magic" },
		{ "mutated rat paralyze", chance = 20, range = 7 },
	},

	armor = 30, defense = 30,
	defenses = {
		{ heals = { 250, 550 }, chance = 9, effect = "poison hit" },
	},
})
