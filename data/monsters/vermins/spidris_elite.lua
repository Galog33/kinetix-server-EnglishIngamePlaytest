monster("Spidris Elite", {
	health = 5000, experience = 4000, speed = 197,
	outfit = { look = 457 },
	race = "venom",
	corpse = 13870,
	prey = false,

	bestiary = {
		number = 797, class = "vermin", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "The Hive: east tower (beyond gates), west tower (including beyond gates), also anywhere Hive Overseers are found (as summons), Hive Outpost.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	steady = 95,

	loot = {
		{ "small ruby", chance = 23.28, count = 5 },
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 100 },
		{ "platinum coin", chance = 45, count = 6 },
		{ "violet gem", chance = 1.12 },
		{ 6299, chance = 4.48 }, -- death ring
		{ "titan axe", chance = 1.44 },
		{ "great mana potion", chance = 20.4, count = 2 },
		{ 281, chance = 3.04 }, -- giant shimmering pearl (green)
		{ "ultimate health potion", chance = 9.25, count = 2 },
		{ "spidris mandible", chance = 27.44 },
		{ "compound eye", chance = 13.21 },
		{ "calopteryx cape", chance = 1.28 },
		{ "carapace shield", chance = 1.17 },
		{ "hive scythe", chance = 1.39 },
	},

	resists = { energy = -5, earth = 100, fire = 15, ice = -3, holy = -10, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 349 } },
	},

	armor = 55, defense = 30, mitigation = 1.74,
})
