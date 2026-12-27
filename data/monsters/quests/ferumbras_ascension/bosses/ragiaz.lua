monster("Ragiaz", {
	description = "Ragiaz",
	health = 280000, experience = 500000, speed = 170,
	outfit = { look = 862, head = 76, body = 57, legs = 19, addons = 3 },
	race = "undead",
	corpse = 22495,
	reward_boss = true,

	boss = { number = 1180, rank = "archfoe" },

	retarget = { every = 5, chance = 8 },
	events = { "AscendantBossesDeath" },

	loot = {
		{ 22516, chance = 1000 }, -- silver token
		{ 6558, chance = 10 }, -- flask of demonic blood
		{ 6558, chance = 10 }, -- flask of demonic blood
		{ 6558, chance = 10 }, -- flask of demonic blood
		{ 6558, chance = 10 }, -- flask of demonic blood
		{ 6558, chance = 10 }, -- flask of demonic blood
		{ 3037, chance = 1 }, -- yellow gem
		{ 16125, chance = 3, count = 5 }, -- cyan crystal fragment
		{ 16126, chance = 3, count = 5 }, -- red crystal fragment
		{ 16127, chance = 3, count = 5 }, -- green crystal fragment
		{ 3026, chance = 3, count = 8 }, -- white pearl
		{ 3029, chance = 3, count = 9 }, -- small sapphire
		{ 3031, chance = 98, count = 200 }, -- gold coin
		{ 3033, chance = 3, count = 5 }, -- small amethyst
		{ 3035, chance = 8, count = 58 }, -- platinum coin
		{ 3038, chance = 1 }, -- green gem
		{ 3039, chance = 1 }, -- red gem
		{ 3041, chance = 1 }, -- blue gem
		{ 3324, chance = 4 }, -- skull staff
		{ 22758, chance = 0.1, unique = true }, -- death gaze
		{ 22866, chance = 0.7 }, -- rift bow
		{ 22867, chance = 0.7 }, -- rift crossbow
		{ 6499, chance = 11 }, -- demonic essence
		{ 7420, chance = 0.5 }, -- reaper's axe
		{ 7426, chance = 4 }, -- amber staff
		{ 238, chance = 3, count = 5 }, -- great mana potion
		{ 239, chance = 3.1, count = 5 }, -- great health potion
		{ 281, chance = 3, count = 5 }, -- giant shimmering pearl (green)
		{ 282, chance = 3, count = 5 }, -- giant shimmering pearl (brown)
		{ 7642, chance = 3.1, count = 5 }, -- great spirit potion
		{ 7643, chance = 3, count = 5 }, -- ultimate health potion
		{ 9057, chance = 3, count = 8 }, -- small topaz
	},

	resists = { earth = 90, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 1400, 2300 } },
		{ element = "death", damage = { 500, 900 }, chance = 20, radius = 4, effect = "small clouds" },
		{ element = "death", damage = { 500, 900 }, chance = 20, range = 4, radius = 4, effect = "poff", missile = "sudden death", aim = "target" },
		{ element = "life drain", damage = { 1000, 1200 }, chance = 20, length = 10, spread = 3, effect = "green magic" },
		{ element = "physical", damage = { 1500, 1900 }, chance = 20, length = 10, spread = 3, effect = "groundshaker" },
		{ slows = { by = 0.6, lasts = 20 }, chance = 20, radius = 7, effect = "poff" },
	},

	armor = 125, defense = 125,
	defenses = {
		{ heals = { 1000, 2000 }, chance = 10, effect = "blue magic" },
		{ hastens = { by = 0.6, lasts = 4 }, chance = 20, effect = "green magic" },
		{ "ragiaz transform", chance = 8 },
	},
})
