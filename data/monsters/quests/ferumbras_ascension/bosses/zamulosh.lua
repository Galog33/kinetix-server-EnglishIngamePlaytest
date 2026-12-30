monster("Zamulosh", {
	description = "Zamulosh",
	health = 300000, experience = 500000, speed = 160,
	outfit = { look = 862, head = 16, body = 12, legs = 73, feet = 55 },
	race = "undead",
	corpse = 22495,
	reward_boss = true, pushes_creatures = false,

	boss = { number = 1181, rank = "archfoe" },

	retarget = { every = 5, chance = 8 },

	shouts = { "I AM ZAMULOSH!" },

	loot = {
		{ 22516, chance = 1000 }, -- silver token
		{ 3031, chance = 98, count = 200 }, -- gold coin
		{ "great spirit potion", chance = 21, count = { 5, 5 } }, -- ASSUMED(15.40): the chance
		{ "small emerald", chance = 19.2 },
		{ "ultimate health potion", chance = 15, count = { 5, 5 } }, -- ASSUMED(15.40): the chance
		{ 281, chance = 14, count = 5 }, -- giant shimmering pearl (green)
		{ 282, chance = 14, count = 5 }, -- giant shimmering pearl (brown)
		{ "great mana potion", chance = 13, count = { 5, 5 } }, -- ASSUMED(15.40): the chance
		{ "flask of demonic blood", chance = 12 }, -- ASSUMED(15.40): the chance
		{ 3029, chance = 12, count = 9 }, -- small sapphire
		{ 3026, chance = 12, count = 8 }, -- white pearl
		{ 6499, chance = 11 }, -- demonic essence
		{ 3033, chance = 10, count = 5 }, -- small amethyst
		{ 9057, chance = 10, count = 8 }, -- small topaz
		{ 16122, chance = 10, count = 6 }, -- green crystal splinter
		{ 16123, chance = 10, count = 6 }, -- brown crystal splinter
		{ 16124, chance = 10, count = 6 }, -- blue crystal splinter
		{ "small ruby", chance = 9.62, count = { 5, 5 } },
		{ 3035, chance = 8, count = 58 }, -- platinum coin
		{ 3053, chance = 6 }, -- time ring
		{ 3098, chance = 6 }, -- ring of healing
		{ "spellbook of mind control", chance = 3.85 },
		{ 3049, chance = 1.5 }, -- stealth ring. ASSUMED(15.40): the chance
		{ 3039, chance = 1 }, -- red gem
		{ 3037, chance = 1 }, -- yellow gem
		{ 3038, chance = 1 }, -- green gem
		{ 3041, chance = 1 }, -- blue gem
		{ 22867, chance = 0.77 }, -- rift crossbow
		{ 8050, chance = 0.77 }, -- crystalline armor
		{ 22726, chance = 0.67 }, -- rift shield
		{ 22762, chance = 0.5, unique = true }, -- maimer
		{ 22755, chance = 0.5, unique = true }, -- book of lies
	},

	resists = { earth = -1, fire = 50, holy = -1 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 1500, 2300 }, every = 3 },
		{ element = "death", damage = { 700, 800 }, every = 1, chance = 10, length = 12, spread = 3, effect = "death area" },
		{ element = "mana drain", damage = { 2600, 3300 }, chance = 20, length = 12, spread = 3, effect = "teleport" },
		{ element = "fire", damage = { 900, 1500 }, chance = 20, length = 6, spread = 2, effect = "fire area" },
		{ slows = { by = 0.6, lasts = 15 }, chance = 35, radius = 8, effect = "red magic" },
	},

	armor = 30, defense = 30,
	defenses = {
		{ heals = { 220, 535 }, chance = 25, effect = "yellow rings" },
		{ "zamulosh invisible", chance = 25 },
	},

})
