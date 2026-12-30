monster("Goshnar's Cruelty", {
	description = "Goshnar's Cruelty",
	health = 300000, experience = 75000, speed = 200,
	outfit = { look = 1303, addons = 3 },
	race = "undead",
	corpse = 33859,
	reward_boss = true,

	boss = { number = 1902, rank = "archfoe" },

	retarget = { every = 2, chance = 10 },
	steady = 95,

	loot = {
		{ "crystal coin", chance = 55, count = { 70, 75 } },
		{ "giant amethyst", chance = 48.6 },
		{ "giant emerald", chance = 21.1 },
		{ "ultimate mana potion", chance = 18, count = { 50, 100 } },
		{ "supreme health potion", chance = 18, count = { 50, 100 } },
		{ "ultimate spirit potion", chance = 18, count = { 50, 100 } },
		{ "bullseye potion", chance = 15, count = { 10, 25 } },
		{ "mastermind potion", chance = 15, count = { 10, 25 } },
		{ "berserk potion", chance = 15, count = { 10, 25 } },
		{ "gold ingot", chance = 13.3 },
		{ "giant sapphire", chance = 10 },
		{ "giant topaz", chance = 10 },
		{ "blue gem", chance = 10, count = 3 },
		{ 3039, chance = 10, count = 3 }, -- red gem
		{ "green gem", chance = 10, count = 3 },
		{ "yellow gem", chance = 10, count = 3 },
		{ "dragon figurine", chance = 10 },
		{ "coral brooch", chance = 7.02 },
		{ "violet gem", chance = 6 },
		{ "white gem", chance = 6, count = 3 },
		{ "the skull of a beast", chance = 2.7 },
		{ "cruelty's chest", chance = 2 },
		{ "cruelty's claw", chance = 2 },
		{ 281, chance = 1.15 }, -- giant shimmering pearl (green)
		{ "figurine of cruelty", chance = 0.4 },
		{ "spectral saddle", chance = 0.4 },
		{ "spectral horse tack", chance = 0.4 },
		{ "bag you desire", chance = 0.1 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 5000 } },
		{ element = "life drain", damage = { 1400, 1800 }, chance = 10, length = 8, effect = "explosion" },
		{ "singlecloudchain", damage = { 1700, 2500 }, every = 6, chance = 40, range = 6 },
		{ element = "physical", damage = { 1000, 2500 }, chance = 30, range = 7, radius = 4, effect = "blood", missile = "explosion", aim = "target" },
		{ element = "death", damage = { 1500, 3000 }, chance = 15, radius = 3, effect = "groundshaker" },
	},

	armor = 160, defense = 160, mitigation = 8.6,
	defenses = {
		{ hastens = { by = 0.5, lasts = 10 }, every = 1, chance = 20, effect = "red magic" },
		{ heals = { 1250, 3250 }, chance = 25, effect = "blue magic" },
	},
})
