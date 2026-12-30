monster("Crape Man", {
	health = 9150, experience = 5040, speed = 155,
	outfit = { look = 1601 },
	corpse = 42210,


	bestiary = {
		number = 2337, class = "humanoid", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Ingol",
	},

	prefers = { nearest = 100 },

	says = { "Ungh! Ungh!", "Klack klack!", "Hugah!" },

	loot = {
		{ "platinum coin", chance = 62.598, count = 25 },
		{ "guardian halberd", chance = 5.48 },
		{ "crab man claws", chance = 4.559, count = 2 },
		{ "green gem", chance = 2.634 },
		{ "magma coat", chance = 2.03 },
		{ "great health potion", chance = 1.75, count = 5 },
		{ 281, chance = 1.488 }, -- giant shimmering pearl (green)
		{ "lightning legs", chance = 0.788 },
		{ "warrior's shield", chance = 0.788 },
		{ "glacier kilt", chance = 0.656 },
		{ "noble axe", chance = 0.612 },
		{ "hammer of wrath", chance = 0.35 },
		{ "ring of the sky", chance = 0.262 },
	},

	resists = { physical = 15, energy = 10, earth = 5, ice = -5, death = -15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 498 } },
		{ element = "physical", damage = { 120, 320 }, every = 3.5, chance = 40, range = 7, missile = "sudden death" },
		{ element = "energy", damage = { 330, 380 }, every = 2.5, chance = 50, range = 7, radius = 4, effect = "purple energy", missile = "energy ball", aim = "target" },
		{ element = "energy", damage = { 311, 370 }, every = 3, chance = 65, length = 3, spread = 3, effect = "energy hit" },
	},

	armor = 80, defense = 50, mitigation = 3.4,
})
