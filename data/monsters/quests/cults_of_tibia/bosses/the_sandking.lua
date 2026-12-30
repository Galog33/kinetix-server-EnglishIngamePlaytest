monster("The Sandking", {
	description = "The Sandking",
	health = 50000, experience = 0, speed = 125,
	outfit = { look = 1013, addons = 1 },
	race = "venom",
	corpse = 25866,
	reward_boss = true, pushes_creatures = false,

	boss = { number = 1444, rank = "archfoe" },

	retarget = { every = 5, chance = 30 },
	steady = 95,

	shouts = { "CRRRK!" },

	loot = {
		{ "gold coin", count = 200 },
		{ "platinum coin", chance = 68.299, count = 30 },
		{ "luminous orb", chance = 35 },
		{ "great mana potion", chance = 31.23, count = 10 },
		{ "yellow gem", chance = 29.46 },
		{ 281, chance = 28.54 }, -- giant shimmering pearl (green)
		{ "ultimate health potion", chance = 28.23, count = 10 },
		{ "blue gem", chance = 21.892 },
		{ "small amethyst", chance = 21, count = 10 },
		{ "small diamond", chance = 21, count = 10 },
		{ 3098, chance = 20 }, -- ring of healing
		{ "small emerald", chance = 19, count = 10 },
		{ "magic sulphur", chance = 18.92 },
		{ "skull staff", chance = 13.79 },
		{ "grasshopper legs", chance = 13.79 },
		{ 3039, chance = 12 }, -- red gem
		{ "green gem", chance = 12 },
		{ 20062, chance = 12, count = 2 }, -- cluster of solace
		{ "small topaz", chance = 11.52, count = 10 },
		{ "huge chunk of crude iron", chance = 10, count = 2 },
		{ 16121, chance = 10, count = 3 }, -- green crystal shard
		{ 16120, chance = 10, count = 3 }, -- violet crystal shard
		{ 16119, chance = 10, count = 3 }, -- blue crystal shard
		{ 3030, chance = 7.36, count = 10 }, -- small ruby
		{ 16161, chance = 7.03 }, -- crystalline axe
		{ "runed sword", chance = 6.666 },
		{ "calopteryx cape", chance = 5.08 },
		{ 7642, chance = 4.8 }, -- great spirit potion
		{ "hailstorm rod", chance = 3.47 },
		{ "silver token", chance = 2.5 },
		{ 7440, chance = 2 }, -- mastermind potion
		{ "gold token", chance = 1.532 },
		{ "blood of the mountain", chance = 1.3 }, -- ASSUMED(15.40): the chance
		{ 3036, chance = 1 }, -- violet gem
		{ 7404, chance = 0.43 }, -- assassin dagger
		{ "cobra crown", chance = 0.4 },
		{ "heart of the mountain", chance = 0.4 },
		{ "djinn blade", chance = 0.2 },
		{ 3341, chance = 0.2 }, -- arcane staff
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "earth", damage = { 0, 500 }, chance = 20, range = 4, radius = 4, effect = "stones", aim = "target" },
		{ slows = { by = 0.65, lasts = 5 }, chance = 20, radius = 5, effect = "red magic" },
	},

	armor = 30, defense = 30,
})
