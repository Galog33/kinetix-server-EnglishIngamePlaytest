monster("Outburst", {
	description = "Outburst",
	health = 290000, experience = 50000, speed = 250,
	outfit = { look = 876, head = 79, body = 3, legs = 94, feet = 3, addons = 3 },
	race = "venom",
	corpse = 23564,
	reward_boss = true,

	boss = { number = 1227, rank = "archfoe" },

	retarget = { every = 2, chance = 25 },
	events = { "HeartBossDeath", "OutburstCharge" },

	loot = {
		{ 3031, count = 200 }, -- gold coin
		{ 3035, count = 10 }, -- platinum coin
		{ 16119, chance = 8, count = 3 }, -- blue crystal shard
		{ 238, chance = 8, count = 10 }, -- great mana potion
		{ 16121, chance = 8, count = 3 }, -- green crystal shard
		{ 3033, chance = 8, count = 10 }, -- small amethyst
		{ 3029, chance = 8, count = 5 }, -- small sapphire
		{ 7643, chance = 8, count = 5 }, -- ultimate health potion
		{ 16120, chance = 8, count = 3 }, -- violet crystal shard
		{ 22721 }, -- gold token
		{ 23509 }, -- mysterious remains
		{ 3038, chance = 8 }, -- green gem
		{ 7427, chance = 6 }, -- chaos mace
		{ 23533, chance = 5 }, -- ring of red plasma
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
