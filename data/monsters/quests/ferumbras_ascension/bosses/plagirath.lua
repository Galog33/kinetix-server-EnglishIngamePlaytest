monster("Plagirath", {
	description = "Plagirath",
	health = 290000, experience = 500000, speed = 160,
	outfit = { look = 862, head = 84, body = 62, legs = 60, feet = 79, addons = 1 },
	race = "venom",
	corpse = 22495,
	reward_boss = true,

	boss = { number = 1199, rank = "archfoe" },

	retarget = { every = 5, chance = 8 },

	shouts = { "I CAN SENSE YOUR BODY ROTTING!", "WITHER AND DIE!", "COME AND RECEIVE MY GIFTS!!", "DEATH AND DECAY!" },

	loot = {
		{ 22516, chance = 1000 }, -- silver token
		{ 3031, chance = 98, count = 200 }, -- gold coin
		{ "flask of demonic blood", chance = 55.8 },
		{ "great spirit potion", chance = 51.2, count = { 5, 5 } },
		{ "great mana potion", chance = 48.8, count = { 5, 5 } },
		{ "green gem", chance = 32.6 },
		{ 3098, chance = 25.6 }, -- ring of healing
		{ "yellow gem", chance = 23.3 },
		{ 16125, chance = 23, count = 6 }, -- cyan crystal fragment
		{ 16126, chance = 23, count = 6 }, -- red crystal fragment
		{ 16127, chance = 23, count = 6 }, -- green crystal fragment
		{ 7643, chance = 23, count = 15 }, -- ultimate health potion
		{ 3039, chance = 22.5 }, -- red gem
		{ "small diamond", chance = 18.3 },
		{ "small emerald", chance = 16.9 },
		{ "terra legs", chance = 16.9 },
		{ 281, chance = 14, count = 5 }, -- giant shimmering pearl (green)
		{ 282, chance = 14, count = 5 }, -- giant shimmering pearl (brown)
		{ "terra mantle", chance = 12.1 },
		{ 3026, chance = 12, count = 8 }, -- white pearl
		{ 3029, chance = 12, count = 9 }, -- small sapphire
		{ "small ruby", chance = 11.3 },
		{ 6499, chance = 11 }, -- demonic essence
		{ 3033, chance = 10, count = 5 }, -- small amethyst
		{ 9057, chance = 10, count = 8 }, -- small topaz
		{ "rift shield", chance = 9.3 },
		{ 3035, chance = 8, count = 58 }, -- platinum coin
		{ 7386, chance = 5 }, -- mercenary sword
		{ 814, chance = 5 }, -- terra amulet
		{ 8073, chance = 4 }, -- spellbook of warding
		{ 10389, chance = 3 }, -- sai
		{ 16117, chance = 1.82 }, -- muck rod
		{ 22727, chance = 0.8 }, -- rift lance
		{ 22866, chance = 0.8 }, -- rift bow
		{ 22867, chance = 0.8 }, -- rift crossbow
		{ "maimer", chance = 0.5 }, -- ASSUMED(15.40): the chance
		{ 22759, chance = 0.5, unique = true }, -- plague bite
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
