monster("Candy Horror", {
	health = 3100, experience = 3000, speed = 115,
	outfit = { look = 1739 },
	race = "chocolate",
	corpse = 48267,

	bestiary = {
		number = 2535, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Chocolate Mines.",
	},

	avoids = { "energy" },

	says = { "We will devour you ...", "Wait for us, little treat ...", "*Horrraa!" },

	loot = {
		{ "gold coin", count = 30 },
		{ "platinum coin", chance = 82, count = 6 },
		{ 281, chance = 6.51 }, -- giant shimmering pearl (green)
		{ 3591, chance = 1.4, count = 2 }, -- stawberries
		{ 48250, chance = 0.44, count = 11 }, -- dark chocolate coin
		{ 48116, chance = 2.49, count = 2 }, -- gummy rotworm
		{ 3036, chance = 1.55 }, -- violet gem
		{ 48252, chance = 1.25 }, -- brigadeiro
		{ 23535, chance = 5.55 }, -- energy bar
		{ 8012, chance = 1.24, count = 2 }, -- raspberry
		{ 7419, chance = 0.502 }, -- dreaded cleaver
		{ 3072, chance = 1.84 }, -- wand of decay
		{ 3429, chance = 2.83 }, -- black shield
	},

	resists = { physical = 5, energy = -10, earth = 10, fire = 5, holy = -15, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "earth", damage = { 120, 300 }, chance = 20, range = 6, radius = 3, effect = "cake", aim = "target" },
		{ element = "death", damage = { 120, 350 }, chance = 15, radius = 6, effect = "cacao" },
		{ element = "physical", damage = { 120, 350 }, chance = 15, effect = "big scratch" },
	},

	armor = 43, defense = 24, mitigation = 1.21,
})
