monster("Razzagorn", {
	description = "Razzagorn",
	health = 290000, experience = 500000, speed = 170,
	outfit = { look = 842, head = 78, body = 94, legs = 13, feet = 126 },
	race = "fire",
	corpse = 22495,
	reward_boss = true,

	boss = { number = 1177, rank = "archfoe" },

	retarget = { every = 5, chance = 8 },
	flees_below = 1,

	says = { "YOUR FUTILE ATTACKS ONLY FEED MY RAGE!", "YOU-ARE-WEAK!!", "DEEESTRUCTIOOON!!" },

	loot = {
		{ 22516, chance = 1000 }, -- silver token
		{ 3031, chance = 98, count = 200 }, -- gold coin
		{ 22193, chance = 46.1, count = 5 }, -- onyx chip
		{ 22194, chance = 46.1, count = 5 }, -- opal
		{ 5021, chance = 46.1, count = 5 }, -- orichalcum pearl
		{ 239, chance = 46.1, count = 5 }, -- great health potion
		{ 7642, chance = 46.1, count = 10 }, -- great spirit potion
		{ "small emerald", chance = 25.6, count = 5 },
		{ "small diamond", chance = 23.3 },
		{ 238, chance = 23, count = 5 }, -- great mana potion
		{ 7643, chance = 23, count = 5 }, -- ultimate health potion
		{ "small ruby", chance = 20 },
		{ "green gem", chance = 16.3 },
		{ 281, chance = 14, count = 5 }, -- giant shimmering pearl (green)
		{ 282, chance = 14, count = 5 }, -- giant shimmering pearl (brown)
		{ 3065, chance = 13 }, -- terra rod
		{ 3026, chance = 12, count = 8 }, -- white pearl
		{ 3029, chance = 12, count = 9 }, -- small sapphire
		{ 6499, chance = 11 }, -- demonic essence
		{ "rift lance", chance = 10 },
		{ 6558, chance = 10 }, -- flask of demonic blood
		{ 6558, chance = 10 }, -- flask of demonic blood
		{ 6558, chance = 10 }, -- flask of demonic blood
		{ 6558, chance = 10 }, -- flask of demonic blood
		{ 6558, chance = 10 }, -- flask of demonic blood
		{ 3033, chance = 10, count = 5 }, -- small amethyst
		{ 9057, chance = 10, count = 8 }, -- small topaz
		{ "rift crossbow", chance = 9.3 },
		{ 3035, chance = 8, count = 58 }, -- platinum coin
		{ 3356, chance = 8 }, -- devil helmet
		{ 7439, chance = 8 }, -- berserk potion
		{ 7440, chance = 4 }, -- mastermind potion
		{ 7443, chance = 4 }, -- bullseye potion
		{ 3036, chance = 1 }, -- violet gem
		{ 3037, chance = 1 }, -- yellow gem
		{ 3039, chance = 1 }, -- red gem
		{ 3041, chance = 1 }, -- blue gem
		{ 22754, chance = 0.5 }, -- visage of the end days
		{ 22762, chance = 0.5, unique = true }, -- maimer
		{ 3422, chance = 0.1, unique = true }, -- great shield
	},

	resists = { fire = 40, holy = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 1000, 2000 } },
		{ element = "fire", damage = { 500, 1000 }, every = 3, chance = 20, length = 10, spread = 3, effect = "burning" },
		{ slows = { by = 0.6, lasts = 15 }, chance = 25, radius = 7, effect = "green rings" },
		{ element = "death", damage = { 500, 700 }, chance = 20, radius = 7, effect = "energy loss" },
		{ element = "fire", damage = { 300, 700 }, chance = 15, radius = 5, effect = "explosion hit" },
		{ element = "death", damage = { 1500, 1800 }, chance = 20, length = 12, spread = 3, effect = "death area" },
		{ element = "fire", damage = { 500, 800 }, chance = 20, length = 10, spread = 3, effect = "burning" },
		{ element = "energy", damage = { 500, 800 }, chance = 20, length = 10, spread = 3, effect = "energy hit" },
	},

	armor = 188, defense = 145,
	defenses = {
		{ heals = { 1000, 3000 }, chance = 15, effect = "blue magic" },
		{ hastens = { by = 0.48, lasts = 6 }, chance = 8, effect = "red magic" },
	},

})
