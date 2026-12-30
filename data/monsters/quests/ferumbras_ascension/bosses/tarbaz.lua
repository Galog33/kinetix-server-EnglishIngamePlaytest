monster("Tarbaz", {
	description = "Tarbaz",
	health = 290000, experience = 500000, speed = 160,
	outfit = { look = 842, body = 21, legs = 19, feet = 3, addons = 2 },
	race = "undead",
	corpse = 22495,
	reward_boss = true,

	boss = { number = 1188, rank = "archfoe" },

	retarget = { every = 5, chance = 8 },

	says = { "You are a failure." },

	loot = {
		{ 22516, chance = 1000 }, -- silver token
		{ 3031, chance = 98, count = 184 }, -- gold coin
		{ "demonic essence", chance = 78.9 },
		{ 7642, chance = 46.1, count = 10 }, -- great spirit potion
		{ 3051, chance = 31.6 }, -- energy ring
		{ 3039, chance = 25.5 }, -- red gem
		{ "small emerald", chance = 23.6 },
		{ 238, chance = 23, count = 10 }, -- great mana potion
		{ 7643, chance = 23, count = 10 }, -- ultimate health potion
		{ "blue gem", chance = 18.2 },
		{ "small diamond", chance = 16.4 },
		{ 281, chance = 14, count = 5 }, -- giant shimmering pearl (green)
		{ 282, chance = 14, count = 5 }, -- giant shimmering pearl (brown)
		{ "rift shield", chance = 13.8 },
		{ 3029, chance = 12, count = 9 }, -- small sapphire
		{ 3026, chance = 12, count = 8 }, -- white pearl
		{ 6558, chance = 10 }, -- flask of demonic blood
		{ 6558, chance = 10 }, -- flask of demonic blood
		{ 6558, chance = 10 }, -- flask of demonic blood
		{ 6558, chance = 10 }, -- flask of demonic blood
		{ 6558, chance = 10 }, -- flask of demonic blood
		{ 9057, chance = 10, count = 8 }, -- small topaz
		{ 3033, chance = 10, count = 5 }, -- small amethyst
		{ 16119, chance = 10, count = 5 }, -- blue crystal shard
		{ 16120, chance = 10, count = 5 }, -- violet crystal shard
		{ 16121, chance = 10, count = 5 }, -- green crystal shard
		{ "chaos mace", chance = 9.76 },
		{ "epee", chance = 9.09 },
		{ 3035, chance = 8, count = 58 }, -- platinum coin
		{ 815, chance = 4 }, -- glacier amulet
		{ 8082, chance = 4 }, -- underworld rod
		{ 3037, chance = 1 }, -- yellow gem
		{ 3038, chance = 1 }, -- green gem
		{ 823, chance = 1 }, -- glacier kilt
		{ 824, chance = 1 }, -- glacier robe
		{ 3036, chance = 1 }, -- violet gem
		{ 3038, chance = 1 }, -- green gem
		{ 22867, chance = 0.8 }, -- rift crossbow
		{ 22727, chance = 0.8 }, -- rift lance
		{ "maimer", chance = 0.5 }, -- ASSUMED(15.40): the chance
		{ 22757, chance = 0.5, unique = true }, -- shroud of despair
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 1000, 2000 } },
		{ element = "fire", damage = { 500, 1000 }, every = 3, chance = 20, length = 10, spread = 3, effect = "burning" },
		{ slows = { by = 0.6, lasts = 15 }, chance = 25, radius = 7, effect = "red magic" },
		{ element = "fire", damage = { 300, 700 }, chance = 15, radius = 5, effect = "burning" },
		{ element = "death", damage = { 500, 800 }, chance = 20, length = 10, spread = 3, effect = "explosion hit" },
		{ element = "fire", damage = { 500, 800 }, chance = 20, length = 8, spread = 3, effect = "fire attack" },
	},

	armor = 100, defense = 120,
	defenses = {
		{ heals = { 900, 3500 }, chance = 10, effect = "green magic" },
		{ hastens = { by = 0.46, lasts = 7 }, every = 3, chance = 30, effect = "red magic" },
	},
})
