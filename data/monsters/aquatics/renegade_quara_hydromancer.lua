monster("Renegade Quara Hydromancer", {
	health = 2000, experience = 1800, speed = 245,
	outfit = { look = 47 },
	corpse = 6066,
	light = { level = 2, color = 35 },
	pushes_creatures = false, prey = false,

	bestiary = {
		number = 1098, class = "aquatic", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Seacrest Grounds when Seacrest Serpents are not spawning.",
	},

	retarget = false,
	avoids = { "energy", "poison" },

	loot = {
		{ "platinum coin", chance = 78, count = 4 },
		{ "quara eye", chance = 20.16 },
		{ "mind stone", chance = 10.71 },
		{ "shrimp", chance = 7.14 },
		{ "small topaz", chance = 6.8, count = 2 },
		{ "small emerald", chance = 6.45, count = 2 },
		{ "great mana potion", chance = 5.88, count = 2 },
		{ "spirit cloak", chance = 5.65 },
		{ "great health potion", chance = 4.95, count = 2 },
		{ "yellow piece of cloth", chance = 3.23 },
		{ "green crystal shard", chance = 3 },
		{ "green piece of cloth", chance = 2.88 },
		{ 3052, chance = 2.19 }, -- life ring
		{ "fish fin", chance = 1.38 },
		{ 281, chance = 1.15 }, -- giant shimmering pearl (green)
		{ "wand of cosmic energy", chance = 1.15 },
		{ "green gem", chance = 0.46 },
		{ "knight armor", chance = 0.46 },
		{ "white pearl", chance = 0.015 }, -- ASSUMED(15.40): the chance
		{ 3098, chance = 0.015 }, -- ring of healing. ASSUMED(15.40): the chance
		{ "black pearl", chance = 0.015 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = -25, earth = -10, fire = 100, drown = 100, ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 110, attack = 90, over_time = { condition = "poison", total = 5, every = 4 }, effect = "blood" },
		{ slows = { by = 0.35, lasts = 15 }, chance = 15, range = 7, effect = "red magic" },
	},

	armor = 30, defense = 15, mitigation = 1.65,
	defenses = {
		{ heals = { 100, 120 }, chance = 15, effect = "blue magic" },
	},
})
