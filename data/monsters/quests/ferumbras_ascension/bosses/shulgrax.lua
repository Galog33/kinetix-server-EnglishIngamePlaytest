monster("Shulgrax", {
	description = "Shulgrax",
	health = 290000, experience = 500000, speed = 160,
	outfit = { look = 842, body = 62, legs = 2, feet = 87, addons = 1 },
	race = "undead",
	corpse = 22495,
	reward_boss = true,

	boss = { number = 1191, rank = "archfoe" },

	retarget = { every = 5, chance = 8 },

	says = { "DAMMMMNNNNAAATIONN!" },
	shouts = { "I WILL FEAST ON YOUR SOUL!", "YOU ARE ALL DAMNED!" },

	loot = {
		{ 22516, chance = 1000 }, -- silver token
		{ 3031, chance = 98, count = 200 }, -- gold coin
		{ 22193, chance = 46.1, count = 5 }, -- onyx chip
		{ 22194, chance = 46.1, count = 5 }, -- opal
		{ 5021, chance = 46.1, count = 5 }, -- orichalcum pearl
		{ 7642, chance = 46.1, count = 10 }, -- great spirit potion
		{ "small ruby", chance = 32.1 },
		{ "blue gem", chance = 25 },
		{ "small emerald", chance = 25 },
		{ 238, chance = 23, count = 5 }, -- great mana potion
		{ 7643, chance = 23, count = 5 }, -- ultimate health potion
		{ "pair of iron fists", chance = 22.6 },
		{ "underworld rod", chance = 17 },
		{ 281, chance = 14, count = 5 }, -- giant shimmering pearl (green)
		{ 282, chance = 14, count = 5 }, -- giant shimmering pearl (brown)
		{ 3026, chance = 12, count = 8 }, -- white pearl
		{ 3029, chance = 12, count = 9 }, -- small sapphire
		{ 6499, chance = 11 }, -- demonic essence
		{ 6558, chance = 10 }, -- flask of demonic blood
		{ 6558, chance = 10 }, -- flask of demonic blood
		{ 6558, chance = 10 }, -- flask of demonic blood
		{ 6558, chance = 10 }, -- flask of demonic blood
		{ 6558, chance = 10 }, -- flask of demonic blood
		{ 3033, chance = 10, count = 5 }, -- small amethyst
		{ 9057, chance = 10, count = 5 }, -- small topaz
		{ 3035, chance = 8, count = 58 }, -- platinum coin
		{ 7451, chance = 1.9 }, -- shadow sceptre
		{ 6299, chance = 1.3 }, -- death ring
		{ 7419, chance = 1.3 }, -- dreaded cleaver
		{ 3019, chance = 1 }, -- demonbone amulet
		{ 3036, chance = 1 }, -- violet gem
		{ 3037, chance = 1 }, -- yellow gem
		{ 3038, chance = 1 }, -- green gem
		{ 3039, chance = 1 }, -- red gem
		{ 7416, chance = 1 }, -- bloody edge
		{ 7427, chance = 1 }, -- chaos mace
		{ 816, chance = 1 }, -- lightning pendant
		{ 822, chance = 1 }, -- lightning legs
		{ 3366, chance = 0.7 }, -- magic plate armor
		{ 22726, chance = 0.7 }, -- rift shield
		{ 22727, chance = 0.7 }, -- rift lance
		{ 22867, chance = 0.7 }, -- rift crossbow
		{ "maimer", chance = 0.5 }, -- ASSUMED(15.40): the chance
		{ 22756, chance = 0.5, unique = true }, -- treader of torment
	},

	resists = { energy = -10, fire = -10, ice = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 1500, 2500 } },
		{ element = "fire", damage = { 500, 1000 }, every = 3, chance = 20, length = 10, spread = 3, effect = "burning" },
		{ slows = { by = 0.6, lasts = 15 }, chance = 25, radius = 7, effect = "red magic" },
		{ element = "fire", damage = { 300, 700 }, chance = 15, radius = 5, effect = "burning" },
		{ element = "death", damage = { 500, 800 }, chance = 20, length = 10, spread = 3, effect = "explosion hit" },
		{ element = "fire", damage = { 500, 800 }, chance = 20, length = 8, spread = 3, effect = "fire attack" },
	},

	armor = 55, defense = 65,
	defenses = {
		{ heals = { 400, 6000 }, every = 3, chance = 35, effect = "blue magic" },
		{ hastens = { by = 0.44, lasts = 6 }, every = 4, chance = 80, effect = "red magic" },
	},
})
