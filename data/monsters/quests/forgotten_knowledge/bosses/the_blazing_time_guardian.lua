monster("The Blazing Time Guardian", {
	description = "The Blazing Time Guardian",
	health = 290000, experience = 50000, speed = 170,
	outfit = { look = 944 },
	race = "undead",
	corpse = 25085,
	light = { level = 5, color = 184 },
	reward_boss = true,

	retarget = { every = 2, chance = 5 },

	loot = {
		{ 3031, count = 100 }, -- gold coin
		{ 3031, count = 100 }, -- gold coin
		{ 3035, count = 25 }, -- platinum coin
		{ 9057, count = 10 }, -- small topaz
		{ 238, count = 5 }, -- great mana potion
		{ 7642, count = 10 }, -- great spirit potion
		{ 16121, count = 3 }, -- green crystal shard
		{ 16120, count = 3 }, -- violet crystal shard
		{ 22721 }, -- gold token
		{ "blue crystal shard", chance = 65.9 },
		{ "ultimate health potion", chance = 54.5 },
		{ "stone skin amulet", chance = 38.6 },
		{ "small amethyst", chance = 22.7 },
		{ "cluster of solace", chance = 22.7 },
		{ "silver token", chance = 22.7 },
		{ "green gem", chance = 19.3 },
		{ 3039, chance = 19.3 }, -- red gem
		{ "blue gem", chance = 18.2 },
		{ "yellow gem", chance = 17.5 },
		{ "small emerald", chance = 15.8 },
		{ "diamond sceptre", chance = 15.8 },
		{ "huge chunk of crude iron", chance = 15.8 },
		{ "small diamond", chance = 15.8 },
		{ 281, chance = 10.5 }, -- giant shimmering pearl
		{ "small ruby", chance = 10.5 },
		{ "magma legs", chance = 9.09 },
		{ "soul stone", chance = 9.09 },
		{ "magic sulphur", chance = 7.02 },
		{ "ancient watch", chance = 6.82 },
		{ "guardian boots", chance = 6.82 },
		{ "glacier robe", chance = 5.26 },
		{ "leather whip", chance = 4.55 },
		{ "runed sword", chance = 4.55 },
		{ "spellscroll of prophecies", chance = 3.51 },
		{ "glacier kilt", chance = 2.27 },
		{ "jade hammer", chance = 2.27 },
		{ 11454, chance = 2 }, -- luminous orb
		{ 7440, chance = 2 }, -- mastermind potion
		{ 3098, chance = 2 }, -- ring of healing
		{ 3324, chance = 1 }, -- skull staff
	},

	resists = { fire = 100, ice = -1 },
	absorbs = { fire = 100 },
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
