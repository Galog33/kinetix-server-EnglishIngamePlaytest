monster("Outburst", {
	description = "Outburst",
	health = 290000, experience = 50000, speed = 250,
	outfit = { look = 876, head = 79, body = 3, legs = 94, feet = 3, addons = 3 },
	race = "venom",
	corpse = 23564,
	reward_boss = true,

	boss = { number = 1227, rank = "archfoe" },

	retarget = { every = 2, chance = 25 },

	loot = {
		{ "energy drink" },
		{ "energy ball" },
		{ "instable proto matter" },
		{ 3031, count = 200 }, -- gold coin
		{ 3035, count = 10 }, -- platinum coin
		{ 22721 }, -- gold token
		{ 23509 }, -- mysterious remains
		{ "great spirit potion", chance = 50.3, count = { 5, 5 } },
		{ "yellow gem", chance = 23.5 },
		{ "blue gem", chance = 21.9 },
		{ "small ruby", chance = 20.9 },
		{ "small emerald", chance = 19.8 },
		{ 3039, chance = 19.8 }, -- red gem
		{ 23529, chance = 15.5 }, -- ring of blue plasma
		{ "small topaz", chance = 15 },
		{ 281, chance = 14.4 }, -- giant shimmering pearl
		{ 23531, chance = 12.3 }, -- ring of green plasma
		{ 23542, chance = 11.2 }, -- collar of blue plasma
		{ "lightning headband", chance = 11.2 },
		{ 23543, chance = 10.2 }, -- collar of green plasma
		{ "bonebreaker", chance = 8.02 },
		{ 16119, chance = 8, count = 3 }, -- blue crystal shard
		{ 238, chance = 8, count = 10 }, -- great mana potion
		{ 16121, chance = 8, count = 3 }, -- green crystal shard
		{ 3033, chance = 8, count = 10 }, -- small amethyst
		{ 3029, chance = 8, count = 5 }, -- small sapphire
		{ 7643, chance = 8, count = 5 }, -- ultimate health potion
		{ 16120, chance = 8, count = 3 }, -- violet crystal shard
		{ 3038, chance = 8 }, -- green gem
		{ "amber staff", chance = 7.49 },
		{ 23544, chance = 7.49 }, -- collar of red plasma
		{ "war axe", chance = 6.42 },
		{ 7427, chance = 6 }, -- chaos mace
		{ 23533, chance = 5 }, -- ring of red plasma
		{ "lightning legs", chance = 3.87 },
		{ "lightning robe", chance = 3.87 },
		{ "composite hornbow", chance = 3.23 },
		{ "violet gem", chance = 2.8 },
		{ 23474, chance = 2, unique = true }, -- tiara of power
		{ 23477, chance = 2, unique = true }, -- void boots
		{ 16160, chance = 2, unique = true }, -- crystalline sword
	},

	resists = { energy = -10, fire = -10, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 300, 1800 } },
		{ "big energy purple wave", damage = { 700, 1300 }, chance = 25 },
		{ element = "death", damage = { 300, 600 }, chance = 25, radius = 4, effect = "energy area", missile = "energy", aim = "target" },
		{ element = "physical", damage = { 800, 1300 }, chance = 25, length = 8, effect = "hit area" },
		{ element = "life drain", damage = { 600, 900 }, chance = 25, length = 8, effect = "blue magic" },
		{ "big skill reducer", chance = 25 },
		{ "anomaly break", chance = 40 },
	},

	armor = 100, defense = 100,
})
