monster("World Devourer", {
	description = "World Devourer",
	health = 25000, experience = 77700, speed = 225,
	outfit = { look = 875, head = 82, body = 79, legs = 84, feet = 94, addons = 3 },
	race = "venom",
	reward_boss = true,

	boss = { number = 1228, rank = "nemesis" },

	retarget = { every = 2, chance = 25 },

	loot = {
		{ "mysterious remains" },
		{ "energy bar", count = { 5, 5 } },
		{ "energy drink", count = { 5, 5 } },
		{ 3031, count = 100 }, -- gold coin
		{ 3035, count = 20 }, -- platinum coin
		{ 22721 }, -- gold token
		{ 23507, chance = 94.8 }, -- crystallized anger
		{ 23508, chance = 94.8 }, -- energy vein
		{ 23477, chance = 76, unique = true }, -- void boots
		{ 16121, chance = 66.2, count = 3 }, -- green crystal shard
		{ 16119, chance = 64.2, count = 3 }, -- blue crystal shard
		{ 23474, chance = 60.8, unique = true }, -- tiara of power
		{ 16120, chance = 60.6, count = 3 }, -- violet crystal shard
		{ 238, chance = 58, count = 5 }, -- great mana potion
		{ 7642, chance = 52.8, count = 5 }, -- great spirit potion
		{ 7643, chance = 52.1, count = 5 }, -- ultimate health potion
		{ "blue gem", chance = 19.3 },
		{ "small ruby", chance = 17.3 },
		{ "small sapphire", chance = 16 },
		{ "small amethyst", chance = 15.2 },
		{ 23529, chance = 15.2 }, -- ring of blue plasma
		{ "yellow gem", chance = 14.9 },
		{ "small topaz", chance = 14.7, count = { 20, 20 } },
		{ 3039, chance = 13.4 }, -- red gem
		{ "small emerald", chance = 12.9 },
		{ "skull staff", chance = 12.4 },
		{ 23543, chance = 10.6 }, -- collar of green plasma
		{ 23544, chance = 10.3 }, -- collar of red plasma
		{ 23531, chance = 10.1 }, -- ring of green plasma
		{ 3038, chance = 10 }, -- green gem
		{ 7426, chance = 10 }, -- amber staff
		{ 23542, chance = 9.28 }, -- collar of blue plasma
		{ 828, chance = 8 }, -- lightning headband
		{ 23533, chance = 8 }, -- ring of red plasma
		{ 3036, chance = 8 }, -- violet gem
		{ "bonebreaker", chance = 7.47 },
		{ 281, chance = 5 }, -- giant shimmering pearl (green)
		{ 282, chance = 5 }, -- giant shimmering pearl (brown)
		{ 23686, chance = 4, unique = true }, -- devourer core
		{ "crystalline armor", chance = 2.58 },
		{ 23684, chance = 2, unique = true }, -- crackling egg
		{ "composite hornbow", chance = 1.93 },
		{ "golden legs", chance = 1.77 },
		{ "runed sword", chance = 0.258 },
		{ "menacing egg", chance = 0.258 },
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
