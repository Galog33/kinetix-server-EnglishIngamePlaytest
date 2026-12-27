monster("The Blazing Time Guardian", {
	description = "The Blazing Time Guardian",
	health = 150000, experience = 50000, speed = 170,
	outfit = { look = 944 },
	race = "undead",
	corpse = 25085,
	light = { level = 5, color = 184 },
	reward_boss = true,

	retarget = { every = 2, chance = 5 },
	events = { "ForgottenKnowledgeBossDeath" },

	loot = {
		{ 3031, count = 100 }, -- gold coin
		{ 3031, count = 100 }, -- gold coin
		{ 3035, count = 25 }, -- platinum coin
		{ 9057, count = 10 }, -- small topaz
		{ 238, count = 5 }, -- great mana potion
		{ 7642, count = 10 }, -- great spirit potion
		{ 16121, count = 3 }, -- green crystal shard
		{ 16120, count = 3 }, -- violet crystal shard
		{ 11454, chance = 2 }, -- luminous orb
		{ 7440, chance = 2 }, -- mastermind potion
		{ 3098, chance = 2 }, -- ring of healing
		{ 3324, chance = 1 }, -- skull staff
		{ 22721 }, -- gold token
	},

	resists = { fire = -100, ice = -1 },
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
	defenses = {
		{ "time guardian lost time", chance = 10 },
	},

	summons = {
		most = 8,
		{ "time waster", chance = 3 },
	},
})
