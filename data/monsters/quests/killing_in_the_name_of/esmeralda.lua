monster("Esmeralda", {
	description = "Esmeralda",
	health = 800, experience = 600, speed = 122,
	outfit = { look = 305 },
	corpse = 8957,
	reward_boss = true,

	retarget = { every = 5, chance = 8 },

	says = { "Fcccccchhhhhh" },

	loot = {
		{ 3031, count = 170 }, -- gold coin
		{ 9668 }, -- mutated rat tail
		{ 3098 }, -- ring of healing
		{ 3035, chance = 95, count = 4 }, -- platinum coin
		{ 3030, chance = 68, count = 3 }, -- small ruby
		{ 3370, chance = 54 }, -- knight armor
		{ 3428, chance = 34 }, -- tower shield
		{ 3269, chance = 31.05 }, -- halberd
		{ 3326, chance = 26 }, -- epee
		{ 811, chance = 8.2 }, -- terra mantle
		{ 3735, chance = 6.5 }, -- stone herb
	},

	resists = { earth = 100, fire = -10, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 170 }, over_time = { condition = "poison", total = 5, every = 4 } },
		{ element = "earth", damage = { 0, 110 }, chance = 30, range = 7, missile = "poison" },
		-- poison
		{ over_time = { condition = "poison", total = 5, every = 2 }, chance = 22, length = 6, spread = 3, effect = "small plants" },
		-- poison
		{ over_time = { condition = "poison", total = 4, every = 2 }, chance = 15, radius = 3, effect = "poison area" },
		{ element = "life drain", damage = { 0, 110 }, chance = 25, radius = 3, effect = "red magic" },
	},

	armor = 15, defense = 15, mitigation = 1.19,
	defenses = {
		{ heals = { 30, 50 }, chance = 5, effect = "blue magic" },
	},
})
