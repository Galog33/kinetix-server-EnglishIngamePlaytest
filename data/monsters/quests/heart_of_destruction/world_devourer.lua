monster("World Devourer", {
	description = "World Devourer",
	health = 25000, experience = 77700, speed = 225,
	outfit = { look = 875, head = 82, body = 79, legs = 84, feet = 94, addons = 3 },
	race = "venom",
	reward_boss = true,

	boss = { number = 1228, rank = "nemesis" },

	retarget = { every = 2, chance = 25 },
	events = { "HeartBossDeath" },

	loot = {
		{ 3031, count = 100 }, -- gold coin
		{ 3035, count = 20 }, -- platinum coin
		{ 16119, chance = 10, count = 3 }, -- blue crystal shard
		{ 238, chance = 10, count = 5 }, -- great mana potion
		{ 7642, chance = 10, count = 5 }, -- great spirit potion
		{ 16121, chance = 10, count = 3 }, -- green crystal shard
		{ 7643, chance = 10, count = 5 }, -- ultimate health potion
		{ 16120, chance = 10, count = 3 }, -- violet crystal shard
		{ 23507, chance = 10 }, -- crystallized anger
		{ 23508, chance = 10 }, -- energy vein
		{ 281, chance = 5 }, -- giant shimmering pearl (green)
		{ 282, chance = 5 }, -- giant shimmering pearl (brown)
		{ 23510, chance = 10 }, -- odd organ
		{ 23520, chance = 10 }, -- plasmatic lightning
		{ 3038, chance = 10 }, -- green gem
		{ 22721 }, -- gold token
		{ 7426, chance = 10 }, -- amber staff
		{ 828, chance = 8 }, -- lightning headband
		{ 23533, chance = 8 }, -- ring of red plasma
		{ 3036, chance = 8 }, -- violet gem
		{ 23474, chance = 6, unique = true }, -- tiara of power
		{ 23477, chance = 6, unique = true }, -- void boots
		{ 23686, chance = 4, unique = true }, -- devourer core
		{ 23684, chance = 2, unique = true }, -- crackling egg
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1600 } },
		{ element = "life drain", damage = { 400, 800 }, chance = 20, length = 10, effect = "red magic" },
		{ element = "death", damage = { 400, 800 }, chance = 20, radius = 4, effect = "small clouds", aim = "target" },
		{ element = "energy", damage = { 400, 800 }, chance = 20, radius = 4, effect = "yellow energy", missile = "energy", aim = "target" },
		{ element = "energy", damage = { 600, 1200 }, chance = 20, length = 10, effect = "energy loss" },
		{ element = "life drain", damage = 0, chance = 20, radius = 8, effect = "red magic" },
		{ "anomaly break", chance = 40 },
		{ "devourer summon", chance = 25 },
	},

	armor = 150, defense = 150,
})
