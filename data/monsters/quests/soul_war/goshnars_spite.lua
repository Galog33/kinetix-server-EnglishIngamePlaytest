monster("Goshnar's Spite", {
	description = "Goshnar's Spite",
	health = 300000, experience = 75000, speed = 150,
	outfit = { look = 1305, addons = 3 },
	race = "undead",
	corpse = 33867,
	reward_boss = true,

	boss = { number = 1903, rank = "archfoe" },

	retarget = { every = 2, chance = 10 },
	steady = 95,

	loot = {
		{ "crystal coin", chance = 55, count = { 70, 75 } },
		{ "ultimate mana potion", chance = 18, count = { 50, 100 } },
		{ "supreme health potion", chance = 18, count = { 50, 100 } },
		{ "ultimate spirit potion", chance = 18, count = { 50, 100 } },
		{ "giant amethyst", chance = 16.3 },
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
		{ "the skull of a beast", chance = 0.4 },
		{ "figurine of spite", chance = 0.4 },
		{ "spite's spirit", chance = 0.4 },
		{ "bag you desire", chance = 0.1 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 5000 } },
		{ element = "earth", damage = { 1400, 2200 }, chance = 10, length = 8, effect = "green rings" },
		{ "singlecloudchain", damage = { 1700, 1900 }, every = 6, chance = 40, range = 6 },
		{ element = "earth", damage = { 1200, 3500 }, chance = 30, range = 7, radius = 4, effect = "green rings", missile = "poison", aim = "target" },
		{ element = "earth", damage = { 1400, 2200 }, chance = 10, length = 8, effect = "green rings" },
		{ frightens = 6, chance = 10 },
	},

	armor = 160, defense = 160, mitigation = 8.6,
	defenses = {
		{ hastens = { by = 0.5, lasts = 10 }, every = 1, chance = 20, effect = "red magic" },
		{ heals = { 1250, 3250 }, chance = 25, effect = "blue magic" },
	},
})
