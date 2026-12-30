monster("Anomaly", {
	description = "anomaly",
	health = 290000, experience = 50000, speed = 200,
	outfit = { look = 876, head = 38, body = 79, legs = 76, feet = 79, addons = 1 },
	race = "venom",
	corpse = 23564,
	reward_boss = true,

	boss = { number = 1219, rank = "archfoe" },

	retarget = { every = 2, chance = 25 },

	loot = {
		{ 22721, count = 4 }, -- gold token
		{ 23509 }, -- mysterious remains
		{ 23510 }, -- odd organ
		{ 3031, count = 200 }, -- gold coin
		{ 3035, count = 30 }, -- platinum coin
		{ "small ruby", chance = 27.2 },
		{ "small emerald", chance = 18.8 },
		{ 23533, chance = 17.8 }, -- ring of red plasma
		{ 3039, chance = 16.8 }, -- red gem
		{ 23544, chance = 8.38 }, -- collar of red plasma
		{ 16119, chance = 8, count = 3 }, -- blue crystal shard
		{ 16120, chance = 8, count = 3 }, -- violet crystal shard
		{ 16121, chance = 8, count = 3 }, -- green crystal shard
		{ 3033, chance = 8, count = 10 }, -- small amethyst
		{ 3028, chance = 8, count = 10 }, -- small diamond
		{ 9057, chance = 8, count = 10 }, -- small topaz
		{ 238, chance = 8, count = 10 }, -- great mana potion
		{ 7642, chance = 8, count = 5 }, -- great spirit potion
		{ 7643, chance = 8, count = 5 }, -- ultimate health potion
		{ 23545, chance = 8, count = 5 }, -- energy drink
		{ 3037, chance = 8 }, -- yellow gem
		{ 23511, chance = 8 }, -- curious matter
		{ 23519, chance = 8 }, -- frozen lightning
		{ 23543, chance = 7.93 }, -- collar of green plasma
		{ 3041, chance = 6 }, -- blue gem
		{ 3038, chance = 6 }, -- green gem
		{ "violet gem", chance = 5.76 },
		{ 16160, chance = 4, unique = true }, -- crystalline sword
		{ 828, chance = 4 }, -- lightning headband
		{ 23542, chance = 3.5 }, -- collar of blue plasma
		{ 23529, chance = 3.5 }, -- ring of blue plasma
		{ 23531, chance = 3.5 }, -- ring of green plasma
		{ 7427, chance = 3 }, -- chaos mace
		{ 7451, chance = 3 }, -- shadow sceptre
		{ 8073, chance = 3 }, -- spellbook of warding
		{ 822, chance = 2.5 }, -- lightning legs
		{ 825, chance = 2.5 }, -- lightning robe
		{ 23474, chance = 1.6, unique = true }, -- tiara of power
		{ 23477, chance = 1.6, unique = true }, -- void boots
		{ 6553, chance = 1.6, unique = true }, -- ruthless axe
		{ 282, chance = 1.6, count = 3 }, -- giant shimmering pearl (brown)
	},

	resists = { physical = -20, energy = -20, earth = 20, fire = -20, ["life drain"] = 100, drown = 100, holy = -20 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 300, 1400 } },
		{ element = "death", damage = { 300, 600 }, chance = 25, radius = 4, effect = "death area", missile = "sudden death", aim = "target" },
		{ "anomaly wave", damage = { 500, 900 }, chance = 25 },
		{ element = "physical", damage = { 600, 1000 }, chance = 25, length = 9, effect = "explosion hit" },
		{ element = "life drain", damage = { 300, 600 }, chance = 25, length = 9, effect = "red magic" },
		{ "anomaly break", chance = 40 },
	},

	armor = 100, defense = 100,
	defenses = {
		{ heals = { 150, 400 }, chance = 30, effect = "blue magic" },
	},
})
