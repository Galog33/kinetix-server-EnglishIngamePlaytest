monster("Shadowpelt", {
	description = "Shadowpelt",
	health = 6000, experience = 4600, speed = 115,
	outfit = { look = 1040 },
	corpse = 27722,
	reward_boss = true,

	boss = { number = 1561, rank = "archfoe" },

	retarget = { every = 2, chance = 11 },
	flees_below = 300,
	avoids = { "fire" },

	-- TibiaWiki, from two bodies only.
	loot = {
		{ "gold coin", chance = 100, count = 100 },
		{ "platinum coin", chance = 100, count = 3 },
		{ "black pearl", chance = 100, count = 2 },
		{ "ham", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "opal", chance = 50 },
		{ "small enchanted sapphire", chance = 100 },
		{ "bear paw", chance = 100 },
		{ "furry club", chance = 100 },
		{ "great health potion", chance = 50 },
		{ "honeycomb", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "spiked squelcher", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "ultimate health potion", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "werebear fur", chance = 100 },
		{ "werebear skull", chance = 100 },
		{ "berserk potion", chance = 15 }, -- ASSUMED(15.40): the chance
		{ 282, chance = 11 }, -- giant shimmering pearl. ASSUMED(15.40): the chance
		{ "tiger eye", chance = 6.9, count = 2 }, -- ASSUMED(15.40): the chance
		{ 281, chance = 5 }, -- giant shimmering pearl (green)
		{ 3098, chance = 3 }, -- ring of healing. ASSUMED(15.40): the chance
		{ "moonlight crystals", chance = 2.5 }, -- ASSUMED(15.40): the chance
		{ "stone skin amulet", chance = 2.3 }, -- ASSUMED(15.40): the chance
		{ "dreaded cleaver", chance = 0.55 },
		{ "fur armor", chance = 0.55 },
		{ "relic sword", chance = 0.55 },
		{ "werewolf amulet", chance = 0.4 }, -- ASSUMED(15.40): the chance
		{ "silver token", chance = 0.15 },
		{ 22103, chance = 0.15 }, -- werebear trophy
		{ "wolf backpack", chance = 0.1 },
	},

	resists = { energy = 15, earth = 40, fire = -5, ice = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 50, attack = 50 },
		{ element = "physical", damage = { 200, 310 }, every = 0.1, chance = 22, radius = 3, effect = "explosion" },
		{ becomes = { monster = "Werebear", lasts = 2 }, every = 1, chance = 1, radius = 1, aim = "target" },
		{ element = "life drain", damage = { 100, 200 }, every = 0.1, chance = 15, radius = 3, effect = "white sound" },
	},

	armor = 30, defense = 30,
	defenses = {
		{ heals = { 120, 310 }, chance = 7, effect = "blue magic" },
		{ hastens = { by = 0.52, lasts = 5 }, chance = 10, effect = "poff" },
	},

	summons = {
		most = 2,
		{ "Werebear", chance = 20 },
	},
})
