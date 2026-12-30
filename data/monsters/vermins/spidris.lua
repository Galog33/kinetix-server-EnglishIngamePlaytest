monster("Spidris", {
	health = 3700, experience = 2600, speed = 195,
	outfit = { look = 457 },
	race = "venom",
	corpse = 13870,

	bestiary = {
		number = 787, class = "vermin", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Hive, Hive Outpost.",
	},

	prefers = { nearest = 100 },
	steady = 95,
	avoids = { "fire", "energy" },

	says = { "Eeeeeeyyyyh!", "Iiiiieeeeeeh!" },

	loot = {
		{ "small ruby", chance = 11.9, count = 5 },
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 100 },
		{ "platinum coin", chance = 45, count = 4 },
		{ "violet gem", chance = 0.77 },
		{ 6299, chance = 2.7 }, -- death ring
		{ "titan axe", chance = 0.92 },
		{ "great mana potion", chance = 11.5, count = 2 },
		{ 281, chance = 1.7 }, -- giant shimmering pearl (green)
		{ "ultimate health potion", chance = 6.25, count = 2 },
		{ "spidris mandible", chance = 14.96 },
		{ "compound eye", chance = 12.5 },
		{ "calopteryx cape", chance = 0.37 },
		{ "carapace shield", chance = 0.72 },
		{ "hive scythe", chance = 0.69 },
	},

	resists = { energy = -5, earth = 100, fire = 15, ice = -3, holy = -10, death = 10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 298 } },
		{ element = "earth", damage = { 150, 310 }, chance = 20, range = 7, radius = 3, effect = "green rings", missile = "poison", aim = "target" },
	},

	armor = 53, defense = 30, mitigation = 2.58,
	defenses = {
		{ hastens = { by = 0.45, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
