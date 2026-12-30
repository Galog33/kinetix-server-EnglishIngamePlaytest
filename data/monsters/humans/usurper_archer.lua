monster("Usurper Archer", {
	health = 7300, experience = 6800, speed = 125,
	outfit = { look = 1316, head = 76, body = 57, legs = 76, feet = 95, addons = 2 },
	corpse = 33981,

	bestiary = {
		number = 1973, class = "human", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Bounac, the Order of the Lion settlement.",
	},

	prefers = { nearest = 100 },
	distance = 4,
	side = "lion usurper", fights = { "player", "lion" },

	says = { "*holding breath*", "I see you there!", "This will be the last thing you witness!" },

	loot = {
		{ "platinum coin", count = 5 },
		{ "ultimate health potion", chance = 75.135, count = 3 },
		{ "meat", chance = 47.703 },
		{ "broken longbow", chance = 14.595 },
		{ "lion cloak patch", chance = 10.135 },
		{ "black pearl", chance = 8.784 },
		{ "warrior helmet", chance = 8.784 },
		{ "mino shield", chance = 8.514 },
		{ "silver brooch", chance = 7.838 },
		{ "knife", chance = 7.703 },
		{ "lion crest", chance = 6.892 },
		{ 281, chance = 5.676 }, -- giant shimmering pearl (green)
		{ "gemmed figurine", chance = 5.28 },
		{ "white pearl", chance = 3.514 },
		{ "knight armor", chance = 3.14 },
		{ "glacier shoes", chance = 2.432 },
		{ "coral brooch", chance = 1.757 },
		{ "assassin dagger", chance = 1.622 },
		{ "wood cape", chance = 1.06 },
		{ "ornate crossbow", chance = 0.946 },
		{ "emerald bangle", chance = 0.811 },
		{ "elvish bow", chance = 0.27 },
	},

	resists = { physical = 10, fire = 10, ice = 20, holy = 10, death = -20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "physical", damage = { 0, 430 }, range = 7, missile = "burst arrow" },
		{ element = "death", damage = { 160, 485 }, every = 6, chance = 12, range = 7, missile = "small holy" },
		{ element = "death", damage = { 160, 545 }, every = 4, chance = 10, range = 7, effect = "death area", missile = "sudden death" },
		{ element = "ice", damage = { 150, 425 }, every = 4, chance = 10, radius = 3, effect = "ice area", aim = "target" },
	},

	armor = 82, defense = 50, mitigation = 3.68,
})
