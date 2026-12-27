monster("Lumbering Carnivor", {
	health = 2600, experience = 1452, speed = 200,
	outfit = { look = 1133, body = 59, legs = 67, feet = 85 },
	corpse = 30065,
	light = { level = 4, color = 107 },

	bestiary = {
		number = 1721, class = "magical", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Carnivora's Rocks.",
	},

	avoids = { "fire" },

	loot = {
		{ "platinum coin", chance = 64.77, count = 3 },
		{ "blue glass plate", chance = 20.84, count = 3 },
		{ "axe", chance = 14.62 },
		{ "ice rapier", chance = 7.6 },
		{ 3264, chance = 5.5 }, -- sword
		{ 281, chance = 1.83 }, -- giant shimmering pearl (green)
		{ "green gem", chance = 1.68 },
		{ "violet gem", chance = 1.56 },
		{ "glorious axe", chance = 1.53 },
		{ "two handed sword", chance = 1.49 },
		{ "blue robe", chance = 0.76 },
		{ "blue gem", chance = 0.99 },
		{ "fur armor", chance = 0.95 },
		{ "green crystal shard", chance = 0.92 },
		{ "focus cape", chance = 0.08 },
	},

	resists = { physical = 20, fire = -40 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 200, 500 } },
		{ element = "physical", damage = { 100, 150 }, chance = 10, radius = 4, effect = "groundshaker" },
	},

	armor = 65, defense = 20, mitigation = 1.82,
	defenses = {
		{ heals = { 150, 200 }, chance = 10, effect = "blue magic" },
	},
})
