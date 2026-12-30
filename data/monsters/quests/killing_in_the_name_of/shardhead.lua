monster("Shardhead", {
	description = "Shardhead",
	health = 800, experience = 650, speed = 97,
	outfit = { look = 261 },
	race = "undead",
	corpse = 7282,
	reward_boss = true, pushes_creatures = false,

	retarget = { every = 2, chance = 5 },
	steady = 50,
	avoids = { "energy", "poison" },

	loot = {
		{ 236 }, -- strong health potion
		{ 3031, chance = 99.7, count = 87 }, -- gold coin
		{ "platinum coin", chance = 82, count = 5 }, -- ASSUMED(15.40): the chance
		{ 7441, chance = 80 }, -- ice cube
		{ 7290, chance = 40 }, -- shard
		{ 9661, chance = 40 }, -- frosty heart
		{ "small sapphire", chance = 8, count = 5 }, -- ASSUMED(15.40): the chance
		{ "small diamond", chance = 6.9, count = 5 }, -- ASSUMED(15.40): the chance
		{ "black pearl", chance = 5.8 }, -- ASSUMED(15.40): the chance
		{ "glacier mask", chance = 1.9 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = -20, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 271 } },
		{ element = "ice", damage = { 0, 90 }, chance = 15, range = 7, effect = "ice attack", missile = "ice" },
		{ slows = { by = 0.36, lasts = 5 }, chance = 12, length = 8, spread = 3, effect = "ice area" },
	},

	armor = 25, defense = 26, mitigation = 1.43,
})
