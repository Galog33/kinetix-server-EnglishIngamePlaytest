monster("Rupture", {
	description = "Rupture",
	health = 290000, experience = 112000, speed = 225,
	outfit = { look = 875, head = 77, body = 79, legs = 3, feet = 85 },
	race = "venom",
	corpse = 23564,
	reward_boss = true,

	boss = { number = 1225, rank = "archfoe" },

	retarget = { every = 2, chance = 25 },

	loot = {
		{ 3031, count = 200 }, -- gold coin
		{ 3035, count = 10 }, -- platinum coin
		{ 23510 }, -- odd organ
		{ 22721 }, -- gold token
		{ 23509 }, -- mysterious remains
		{ "great spirit potion", chance = 67.9, count = { 5, 5 } },
		{ "great mana potion", chance = 48.2 },
		{ "small emerald", chance = 26.8 },
		{ 3039, chance = 21.4 }, -- red gem
		{ "yellow gem", chance = 19.6 },
		{ "small topaz", chance = 19.4, count = { 10, 10 } },
		{ "small diamond", chance = 18.1 },
		{ "shadow sceptre", chance = 17.9 },
		{ 281, chance = 17.9 }, -- giant shimmering pearl
		{ "blue gem", chance = 17.4 },
		{ 23529, chance = 14.6 }, -- ring of blue plasma
		{ 23542, chance = 11.8 }, -- collar of blue plasma
		{ "amber staff", chance = 11.8 },
		{ 23544, chance = 9.72 }, -- collar of red plasma
		{ "lightning headband", chance = 9.03 },
		{ 23543, chance = 8.33 }, -- collar of green plasma
		{ "violet gem", chance = 8.33 },
		{ 7643, chance = 8, count = 5 }, -- ultimate health potion
		{ 16119, chance = 8, count = 3 }, -- blue crystal shard
		{ 16121, chance = 8, count = 3 }, -- green crystal shard
		{ 3033, chance = 8, count = 10 }, -- small amethyst
		{ 3029, chance = 8, count = 5 }, -- small sapphire
		{ 16120, chance = 8, count = 3 }, -- violet crystal shard
		{ 23535, chance = 8, count = 5 }, -- energy bar
		{ 23506, chance = 8 }, -- plasma pearls
		{ "crystalline armor", chance = 7.14 },
		{ 3038, chance = 6 }, -- green gem
		{ 7427, chance = 6 }, -- chaos mace
		{ "lightning legs", chance = 4.17 },
		{ 23531, chance = 4 }, -- ring of green plasma
		{ 23533, chance = 4 }, -- ring of red plasma
		{ "berserker", chance = 2.15 },
		{ "ruthless axe", chance = 2.08 },
		{ 23474, chance = 2, unique = true }, -- tiara of power
		{ 23477, chance = 2, unique = true }, -- void boots
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 250, 1000 } },
		{ element = "energy", damage = { 350, 800 }, chance = 25, length = 10, effect = "energy loss" },
		{ element = "death", damage = { 150, 300 }, chance = 25, radius = 4, effect = "small clouds", missile = "sudden death", aim = "target" },
		{ "rupture wave", damage = { 700, 1100 }, chance = 20 },
		{ element = "life drain", damage = { 300, 600 }, chance = 25, length = 9, effect = "red magic" },
		{ "anomaly break", chance = 40 },
	},

	armor = 100, defense = 100,
	defenses = {
		{ heals = { 150, 400 }, chance = 15, effect = "blue magic" },
	},
})
