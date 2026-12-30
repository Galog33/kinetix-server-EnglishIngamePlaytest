monster("Goshnar's Greed", {
	description = "Goshnar's Greed",
	health = 300000, experience = 150000, speed = 200,
	outfit = { look = 1304, addons = 3 },
	race = "undead",
	corpse = 33863,
	reward_boss = true,

	boss = { number = 1905, rank = "archfoe" },

	retarget = { every = 2, chance = 10 },
	steady = 95,

	loot = {
		{ "crystal coin", chance = 55, count = { 70, 75 } },
		{ "giant ruby", chance = 26.5 },
		{ "greed's arm", chance = 25 },
		{ "gold ingot", chance = 24.5 },
		{ "ultimate mana potion", chance = 18, count = { 50, 100 } },
		{ "supreme health potion", chance = 18, count = { 50, 100 } },
		{ "ultimate spirit potion", chance = 18, count = { 50, 100 } },
		{ "bullseye potion", chance = 15, count = { 10, 25 } },
		{ "mastermind potion", chance = 15, count = { 10, 25 } },
		{ "berserk potion", chance = 15, count = { 10, 25 } },
		{ "giant sapphire", chance = 10 },
		{ "giant topaz", chance = 10 },
		{ "blue gem", chance = 10, count = 3 },
		{ 3039, chance = 10, count = 3 }, -- red gem
		{ "green gem", chance = 10, count = 3 },
		{ "yellow gem", chance = 10, count = 3 },
		{ "dragon figurine", chance = 10 },
		{ "violet gem", chance = 6 },
		{ "white gem", chance = 6, count = 3 },
		{ 281, chance = 1.15 }, -- giant shimmering pearl (green)
		{ "figurine of greed", chance = 0.4 },
		{ "the skull of a beast", chance = 0.4 },
		{ "bag you desire", chance = 0.1 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 5000 } },
		{ element = "death", damage = { 1500, 2000 }, chance = 30, range = 7, radius = 5, effect = "groundshaker", missile = "death", aim = "target" },
		{ element = "fire", damage = { 1200, 2200 }, chance = 20, length = 8, effect = "fire area" },
		{ "singlecloudchain", damage = { 1300, 1700 }, every = 6, chance = 40, range = 6 },
	},

	armor = 160, defense = 160, mitigation = 8.6,
	defenses = {
		{ hastens = { by = 0.5, lasts = 10 }, every = 1, chance = 20, effect = "red magic" },
		{ heals = { 1250, 3250 }, chance = 25, effect = "blue magic" },
	},
})
