monster("The Souldespoiler", {
	description = "The Souldespoiler",
	health = 290000, experience = 50000, speed = 125,
	outfit = { look = 875, body = 3, legs = 77, feet = 81 },
	corpse = 23564,
	reward_boss = true,

	boss = { number = 1422, rank = "archfoe" },

	retarget = { every = 6, chance = 30 },
	steady = 95,
	events = { "CultsOfTibiaBossDeath" },

	says = { "Stop freeing the souls! They are mine alone!", "The souls shall not escape me! ", " You will be mine!" },

	loot = {
		{ "curious matter", chance = 8.92, count = 10 },
		{ 23516, chance = 20 }, -- instable proto matter
		{ 282, chance = 26.9 }, -- giant shimmering pearl (brown)
		{ "wand of defiance", chance = 8.92 },
		{ "rift lance", chance = 13.2 },
		{ "rift crossbow", chance = 7.62 },
		{ "haunted blade", chance = 9.7 },
		{ "silver token", chance = 2.32 },
		{ "gold token", chance = 1.532 },
		{ "sapphire hammer", chance = 14 },
		{ "gold coin", count = 200 },
		{ "platinum coin", chance = 29.84, count = 35 },
		{ "wand of defiance", chance = 8.723 },
		{ "yellow gem", chance = 29.46 },
		{ "blue gem", chance = 21.892 },
		{ "medusa shield", chance = 7.27 },
		{ "underworld rod", chance = 9.51 },
		{ "mysterious remains" },
		{ "prismatic quartz", chance = 13.39, count = 10 },
		{ "small diamond", chance = 12.76, count = 10 },
		{ "small amethyst", chance = 14.7, count = 10 },
		{ "small topaz", chance = 11.52, count = 10 },
		{ "small sapphire", chance = 13.79, count = 10 },
		{ "small emerald", chance = 14.7, count = 10 },
		{ "small amethyst", chance = 12.259, count = 10 },
		{ "odd organ" },
		{ "energy bar", chance = 16.872, count = 3 },
		{ "ultimate health potion", chance = 27.652, count = 10 },
		{ "great mana potion", chance = 33.721, count = 10 },
		{ "great spirit potion", chance = 25.69, count = 10 },
		{ "blade of corruption", chance = 3.775 },
		{ "magma boots", chance = 15.89 },
		{ "spark sphere", chance = 80 },
		{ "spellbook of lost souls", chance = 7.89 },
		{ "shield of corruption", chance = 0.15 },
		{ "plasma pearls" },
		{ "spiked squelcher", chance = 16.892, count = 2 },
	},

	resists = { energy = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 783 } },
		{ element = "death", damage = { 30, 181 }, chance = 60, range = 7, radius = 3, effect = "small clouds", missile = "sudden death", aim = "target" },
		{ element = "energy", damage = { 210, 538 }, chance = 50, length = 7, spread = 2, effect = "purple energy" },
		{ element = "drown", damage = { 125, 640 }, every = 3, chance = 30, length = 9, effect = "energy loss" },
	},

	armor = 40, defense = 40,
	defenses = {
		{ heals = { 1000, 7000 }, effect = "blue magic" },
	},

	summons = {
		most = 5,
		{ "Freed Soul", every = 5, chance = 5 },
	},
})
