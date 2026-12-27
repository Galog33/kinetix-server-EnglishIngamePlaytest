monster("Eradicator", {
	description = "Eradicator",
	health = 290000, experience = 50000, speed = 225,
	outfit = { look = 875, head = 79, body = 3, legs = 114, feet = 79, addons = 1 },
	race = "venom",
	corpse = 23564,
	reward_boss = true,

	boss = { number = 1226, rank = "archfoe" },

	retarget = { every = 2, chance = 25 },
	events = { "HeartBossDeath", "EradicatorTransform" },

	loot = {
		{ 3031, count = 200 }, -- gold coin
		{ 3035, count = 25 }, -- platinum coin
		{ 16121, chance = 8, count = 3 }, -- green crystal shard
		{ 238, chance = 8, count = 5 }, -- great mana potion
		{ 7642, chance = 8, count = 5 }, -- great spirit potion
		{ 3033, chance = 8, count = 5 }, -- small amethyst
		{ 3030, chance = 8, count = 5 }, -- small ruby
		{ 9057, chance = 8, count = 5 }, -- small topaz
		{ 7643, chance = 8, count = 10 }, -- ultimate health potion
		{ 16120, chance = 8, count = 3 }, -- violet crystal shard
		{ 23535, chance = 8 }, -- energy bar
		{ 23520, chance = 8 }, -- plasmatic lightning
		{ 23516, chance = 8 }, -- instable proto matter
		{ 22721 }, -- gold token
		{ 23509 }, -- mysterious remains
		{ 23510 }, -- odd organ
		{ 3041, chance = 6 }, -- blue gem
		{ 3038, chance = 6 }, -- green gem
		{ 8073, chance = 6 }, -- spellbook of warding
		{ 3333, chance = 4 }, -- crystal mace
		{ 23529, chance = 3.5 }, -- ring of blue plasma
		{ 23531, chance = 3.5 }, -- ring of green plasma
		{ 23533, chance = 3.5 }, -- ring of red plasma
		{ 3554, chance = 5, unique = true }, -- steel boots
		{ 8075, chance = 3, unique = true }, -- spellbook of lost souls
		{ "spark sphere" },
	},

	resists = { physical = 50, energy = 50, earth = 50, fire = 50, ["life drain"] = 50, ["mana drain"] = 50, drown = 50, ice = 50, holy = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 300, 1800 } },
		{ element = "physical", damage = { 600, 1000 }, chance = 20, length = 8, effect = "blocked hit" },
		{ element = "physical", damage = { 600, 1000 }, chance = 20, length = 8, effect = "energy hit" },
		{ element = "physical", damage = { 450, 900 }, chance = 20, radius = 8, effect = "blocked hit" },
		{ "big energy wave", damage = { 700, 1000 }, chance = 20 },
		{ element = "death", damage = { 300, 600 }, chance = 25, radius = 4, effect = "energy hit", aim = "target" },
		{ "anomaly break", chance = 40 },
	},

	armor = 100, defense = 100,
})
