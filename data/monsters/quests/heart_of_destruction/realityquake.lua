monster("Realityquake", {
	description = "Realityquake",
	health = 110000, experience = 20000, speed = 200,
	outfit = { item = 1949 },
	race = "venom",
	corpse = 23567,
	reward_boss = true,

	boss = { number = 1218, rank = "archfoe" },

	retarget = { every = 3, chance = 20 },

	loot = {
		{ "platinum coin", count = { 25, 25 } },
		{ 3031, count = 200 }, -- gold coin
		{ 22721 }, -- gold token
		{ 23509 }, -- mysterious remains
		{ 23510 }, -- odd organ
		{ "small amethyst", chance = 31.1 },
		{ 23477, chance = 26.2 }, -- void boots
		{ "yellow gem", chance = 23 },
		{ "small sapphire", chance = 23 },
		{ "green gem", chance = 16.4 },
		{ "blue gem", chance = 16.4 },
		{ "small topaz", chance = 16.4 },
		{ 23543, chance = 12.8 }, -- collar of green plasma
		{ "lightning robe", chance = 11 },
		{ "crystal mace", chance = 10.5 },
		{ 23529, chance = 9.88 }, -- ring of blue plasma
		{ 23544, chance = 9.88 }, -- collar of red plasma
		{ "lightning headband", chance = 8.72 },
		{ 238, chance = 8, count = 5 }, -- great mana potion
		{ 7642, chance = 8, count = 5 }, -- great spirit potion
		{ 7643, chance = 8, count = 5 }, -- ultimate health potion
		{ 23535, chance = 8, count = 5 }, -- energy bar
		{ 16119, chance = 8, count = 3 }, -- blue crystal shard
		{ 16121, chance = 8, count = 3 }, -- green crystal shard
		{ 3032, chance = 8, count = 5 }, -- small emerald
		{ 3030, chance = 8, count = 5 }, -- small ruby
		{ 16120, chance = 8, count = 3 }, -- violet crystal shard
		{ 23507, chance = 8 }, -- crystallized anger
		{ 23508, chance = 8 }, -- energy vein
		{ 3039, chance = 8 }, -- red gem
		{ 3073, chance = 8 }, -- wand of cosmic energy
		{ 23542, chance = 6.98 }, -- collar of blue plasma
		{ 23531, chance = 6 }, -- ring of green plasma
		{ 23533, chance = 6 }, -- ring of red plasma
		{ "violet gem", chance = 5.81 },
		{ "crystalline armor", chance = 4.27 },
		{ 281, chance = 4 }, -- giant shimmering pearl (green)
		{ 282, chance = 4 }, -- giant shimmering pearl (brown)
		{ "golden legs", chance = 2.33 },
		{ 23474, chance = 2.33 }, -- tiara of power
		{ "vile axe", chance = 1.71 },
		{ "nightmare blade", chance = 1.64 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 400, 1000 } },
		{ element = "energy", damage = { 350, 800 }, chance = 25, length = 10, effect = "energy area" },
		{ element = "physical", damage = { 350, 800 }, chance = 25, length = 10, effect = "blocked hit" },
		{ element = "physical", damage = { 240, 600 }, chance = 25, radius = 5, effect = "poff", aim = "target" },
		{ element = "holy", damage = { 240, 600 }, chance = 25, radius = 5, effect = "holy", missile = "holy", aim = "target" },
		{ element = "earth", damage = { 200, 450 }, chance = 25, length = 4, spread = 2, effect = "red magic" },
		{ element = "death", damage = { 240, 600 }, chance = 25, radius = 5, effect = "small clouds", missile = "sudden death", aim = "target" },
		{ "anomaly break", chance = 40 },
	},

	armor = 100, defense = 100,
	defenses = {
		{ heals = 0, chance = 15, radius = 8, effect = "poff" },
	},
})
