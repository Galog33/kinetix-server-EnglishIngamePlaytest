monster("The Souldespoiler", {
	description = "The Souldespoiler",
	health = 290000, experience = 50000, speed = 125,
	outfit = { look = 875, body = 3, legs = 77, feet = 81 },
	corpse = 23564,
	reward_boss = true,

	boss = { number = 1422, rank = "archfoe" },

	retarget = { every = 6, chance = 30 },
	steady = 95,

	says = { "Stop freeing the souls! They are mine alone!", "The souls shall not escape me! ", " You will be mine!" },

	loot = {
		{ "gold coin", count = 200 },
		{ "mysterious remains" },
		{ "odd organ" },
		{ "plasma pearls" },
		{ "spark sphere", chance = 80 },
		{ "great mana potion", chance = 33.721, count = 10 },
		{ "platinum coin", chance = 29.84, count = 35 },
		{ "yellow gem", chance = 29.46 },
		{ "ultimate health potion", chance = 27.652, count = 10 },
		{ 282, chance = 26.9 }, -- giant shimmering pearl (brown)
		{ "great spirit potion", chance = 25.69, count = 10 },
		{ "blue gem", chance = 21.892 },
		{ 23516, chance = 20 }, -- instable proto matter
		{ 3039, chance = 17.5 }, -- red gem
		{ "spiked squelcher", chance = 16.892, count = 2 },
		{ "energy bar", chance = 16.872, count = 3 },
		{ "magma boots", chance = 15.89 },
		{ "green gem", chance = 15.1 },
		{ "small amethyst", chance = 14.7, count = 10 },
		{ "small emerald", chance = 14.7, count = 10 },
		{ "sapphire hammer", chance = 14 },
		{ "small sapphire", chance = 13.79, count = 10 },
		{ "prismatic quartz", chance = 13.39, count = 10 },
		{ "rift lance", chance = 13.2 },
		{ "small diamond", chance = 12.76, count = 10 },
		{ "small amethyst", chance = 12.259, count = 10 },
		{ "dreaded cleaver", chance = 12 },
		{ "small topaz", chance = 11.52, count = 10 },
		{ "haunted blade", chance = 9.7 },
		{ "underworld rod", chance = 9.51 },
		{ "curious matter", chance = 8.92, count = 10 },
		{ "wand of defiance", chance = 8.92 },
		{ "wand of defiance", chance = 8.723 },
		{ "spellbook of lost souls", chance = 7.89 },
		{ "rift crossbow", chance = 7.62 },
		{ "medusa shield", chance = 7.27 },
		{ "violet gem", chance = 4.94 },
		{ "blade of corruption", chance = 3.775 },
		{ "spellbook of enlightenment", chance = 3.7 },
		{ "silver token", chance = 2.32 },
		{ "heart of the mountain", chance = 1.59 },
		{ "impaler", chance = 1.59 },
		{ "gold token", chance = 1.532 },
		{ "shield of corruption", chance = 0.15 },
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
