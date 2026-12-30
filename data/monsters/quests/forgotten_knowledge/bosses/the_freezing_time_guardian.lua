monster("The Freezing Time Guardian", {
	description = "The Freezing Time Guardian",
	health = 290000, experience = 50000, speed = 170,
	outfit = { look = 943 },
	race = "undead",
	corpse = 25085,
	light = { level = 5, color = 107 },
	reward_boss = true,

	retarget = { every = 2, chance = 5 },

	loot = {
		{ 3031, count = 100 }, -- gold coin
		{ 3031, count = 100 }, -- gold coin
		{ 3035, count = 25 }, -- platinum coin
		{ 3033, count = 10 }, -- small amethyst
		{ 3028, count = 10 }, -- small diamond
		{ 238, count = 5 }, -- great mana potion
		{ 7643, count = 10 }, -- ultimate health potion
		{ 16119, count = 3 }, -- blue crystal shard
		{ 16121, count = 3 }, -- green crystal shard
		{ 16120, count = 3 }, -- violet crystal shard
		{ 3041 }, -- blue gem
		{ 22721 }, -- gold token
		{ 22516 }, -- silver token
		{ "great spirit potion", chance = 51.6 },
		{ 3039, chance = 27.9 }, -- red gem
		{ "small emerald", chance = 25.6 },
		{ "small ruby", chance = 19.4 },
		{ "cluster of solace", chance = 18.6 },
		{ "yellow gem", chance = 16.3 },
		{ "green gem", chance = 16.1 },
		{ "small topaz", chance = 14 },
		{ "huge chunk of crude iron", chance = 14 },
		{ "soul stone", chance = 14 },
		{ "diamond sceptre", chance = 14 },
		{ 281, chance = 11.6 }, -- giant shimmering pearl
		{ "leather whip", chance = 3.23 },
		{ "glacier kilt", chance = 3.23 },
		{ "magma coat", chance = 3.23 },
		{ 11454, chance = 2 }, -- luminous orb
		{ 7440, chance = 2 }, -- mastermind potion
		{ 3098, chance = 2 }, -- ring of healing
		{ 3036, chance = 2 }, -- violet gem
		{ 3324, chance = 1 }, -- skull staff
		{ 3081, chance = 1 }, -- stone skin amulet
		{ 3439, chance = 0.1 }, -- phoenix shield
		{ 7417, chance = 0.1 }, -- runed sword
	},

	resists = { fire = -1, ice = 100 },
	absorbs = { ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 190, attack = 300 },
		{ element = "death", damage = { 600, 780 }, chance = 15, range = 7, radius = 4, effect = "energy hit", missile = "energy", aim = "target" },
		{ element = "energy", damage = { 600, 780 }, chance = 15, length = 9, effect = "energy hit" },
		{ element = "energy", damage = { 600, 780 }, chance = 15, length = 9, effect = "energy area" },
		-- energy damage
		{ over_time = { condition = "energy", total = 2000, every = 2 }, chance = 20, radius = 7, effect = "blocked hit" },
		-- bleed
		{ over_time = { condition = "bleeding", total = 2000, every = 2 }, chance = 20, length = 9, effect = "blocked hit" },
	},

	armor = 70, defense = 70,
})
