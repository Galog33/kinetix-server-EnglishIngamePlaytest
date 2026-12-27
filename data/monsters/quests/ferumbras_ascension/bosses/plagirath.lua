monster("Plagirath", {
	description = "Plagirath",
	health = 290000, experience = 500000, speed = 160,
	outfit = { look = 862, head = 84, body = 62, legs = 60, feet = 79, addons = 1 },
	race = "venom",
	corpse = 22495,
	reward_boss = true,

	boss = { number = 1199, rank = "archfoe" },

	retarget = { every = 5, chance = 8 },
	events = { "AscendantBossesDeath" },

	shouts = { "I CAN SENSE YOUR BODY ROTTING!", "WITHER AND DIE!", "COME AND RECEIVE MY GIFTS!!", "DEATH AND DECAY!" },

	loot = {
		{ 22516, chance = 1000 }, -- silver token
		{ 10389, chance = 3 }, -- sai
		{ 16117, chance = 1.82 }, -- muck rod
		{ 16125, chance = 23, count = 6 }, -- cyan crystal fragment
		{ 16126, chance = 23, count = 6 }, -- red crystal fragment
		{ 16127, chance = 23, count = 6 }, -- green crystal fragment
		{ 3026, chance = 12, count = 8 }, -- white pearl
		{ 3029, chance = 12, count = 9 }, -- small sapphire
		{ 3031, chance = 98, count = 200 }, -- gold coin
		{ 3033, chance = 10, count = 5 }, -- small amethyst
		{ 3035, chance = 8, count = 58 }, -- platinum coin
		{ 22727, chance = 0.8 }, -- rift lance
		{ 22759, chance = 0.5, unique = true }, -- plague bite
		{ 22866, chance = 0.8 }, -- rift bow
		{ 22867, chance = 0.8 }, -- rift crossbow
		{ 6499, chance = 11 }, -- demonic essence
		{ 7386, chance = 5 }, -- mercenary sword
		{ 281, chance = 14, count = 5 }, -- giant shimmering pearl (green)
		{ 282, chance = 14, count = 5 }, -- giant shimmering pearl (brown)
		{ 814, chance = 5 }, -- terra amulet
		{ 7643, chance = 23, count = 15 }, -- ultimate health potion
		{ 8073, chance = 4 }, -- spellbook of warding
		{ 9057, chance = 10, count = 8 }, -- small topaz
	},

	resists = { energy = -10, earth = 100, fire = -25, ice = 10, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 1300, 2250 } },
		{ element = "earth", damage = { 500, 900 }, chance = 20, radius = 4, effect = "green rings" },
		{ element = "death", damage = { 500, 900 }, chance = 20, range = 4, radius = 4, effect = "poff", aim = "target" },
		{ element = "earth", damage = { 1000, 1200 }, chance = 20, length = 10, spread = 3, effect = "poff" },
		{ element = "life drain", damage = { 1500, 1900 }, chance = 20, length = 10, spread = 3, effect = "poff" },
		{ slows = { by = 0.6, lasts = 20 }, chance = 20, radius = 7, effect = "green magic" },
		{ "plagirath bog", every = 20, chance = 25 },
	},

	armor = 125, defense = 125,
	defenses = {
		{ heals = { 3000, 4000 }, chance = 15, effect = "blue magic" },
		{ hastens = { by = 0.44, lasts = 6 }, chance = 30, effect = "red magic" },
		{ "plagirath summon", chance = 15 },
		{ "plagirath heal", chance = 17 },
	},
})
