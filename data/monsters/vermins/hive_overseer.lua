monster("Hive Overseer", {
	health = 7500, experience = 5500, speed = 115,
	outfit = { look = 458 },
	race = "venom",
	corpse = 13937,
	prey = false,

	bestiary = {
		number = 801, class = "vermin", kills = { 100, 1000, 2500 }, points = 50, stars = 4, occurrence = "rare",
		places = "The Hive towers: on the highest floor of each tower, and in many of the closed rooms accessed with pheromones; many in the large underground room of the west tower. Liberty Bay Hive Outpost: one spawn on the second floor underground.",
	},

	prefers = { nearest = 100 },
	distance = 4, steady = 95,

	says = { "Zopp!", "Kropp!" },

	loot = {
		{ "small ruby", chance = 16, count = 2 },
		{ "gold coin", chance = 40, count = 100 },
		{ "gold coin", chance = 58, count = 98 },
		{ "platinum coin", chance = 84, count = 6 },
		{ "steel boots", chance = 0.55 },
		{ "great mana potion", chance = 18 },
		{ 281, chance = 6 }, -- giant shimmering pearl (green)
		{ "ultimate health potion", chance = 12 },
		{ "gold ingot", chance = 29 },
		{ "kollos shell", chance = 28 },
		{ "compound eye", chance = 16 },
		{ "calopteryx cape", chance = 0.83 },
		{ "carapace shield", chance = 0.92 },
		{ "hive scythe", chance = 1.65 },
		{ "gooey mass", chance = 13, count = 2 },
		{ "hive bow", chance = 0.83 },
	},

	resists = { physical = 30, energy = 20, earth = 100, fire = 40, ice = 5, holy = 10, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "earth", damage = { 60, 80 }, chance = 20, radius = 4, effect = "poison area" },
		-- poison
		{ over_time = { condition = "poison", total = { 600, 1000 }, every = 2 }, chance = 20, radius = 4, effect = "green rings" },
	},

	armor = 57, defense = 45, mitigation = 2.4,
	defenses = {
		{ heals = { 50, 100 }, chance = 50, effect = "blue magic" },
		{ heals = { 500, 700 }, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "Spidris Elite Summon", chance = 40 },
	},
})
