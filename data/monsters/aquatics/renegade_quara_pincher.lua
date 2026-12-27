monster("Renegade Quara Pincher", {
	health = 2800, experience = 2200, speed = 198,
	outfit = { look = 77 },
	corpse = 6063,
	light = { level = 2, color = 35 },
	pushes_creatures = false, prey = false,

	bestiary = {
		number = 1100, class = "aquatic", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Seacrest Grounds when Seacrest Serpents are not spawning.",
	},

	retarget = false,
	avoids = { "energy", "poison" },

	loot = {
		{ "platinum coin", chance = 80, count = 5 },
		{ "quara pincers", chance = 18.8 },
		{ "great mana potion", chance = 9.72, count = 2 },
		{ "great health potion", chance = 9.01, count = 2 },
		{ "small ruby", chance = 9.01, count = 2 },
		{ "small diamond", chance = 7.06, count = 2 },
		{ "mind stone", chance = 6.14 },
		{ 3039, chance = 5.12 }, -- red gem
		{ "shrimp", chance = 4.81, count = 5 },
		{ "vortex bolt", chance = 3.79, count = 5 },
		{ 281, chance = 1.43 }, -- giant shimmering pearl (green)
		{ "warrior helmet", chance = 1.43 },
		{ "fish fin", chance = 0.92 },
		{ "crown armor", chance = 0.611 },
		{ 3053, chance = 0.41 }, -- time ring
		{ "talon", chance = 0.31 },
		{ "glacier robe", chance = 0.2 },
		{ "giant shrimp", chance = 0.1 },
		{ "twiceslicer", chance = 0.1 },
	},

	resists = { energy = -25, earth = -10, fire = 100, drown = 100, ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 90, attack = 60, effect = "blood" },
		{ slows = { by = 0.3, lasts = 3 }, chance = 20, range = 1, effect = "red magic" },
	},

	armor = 85, defense = 50, mitigation = 1.26,
})
