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

	says = { "Me clomping!", "Vroosh!!!", "Stampede!" },

	loot = {
		{ "platinum coin", chance = 100, count = 3 },
		{ "blue glass plate", chance = 33.1, count = 3 },
		{ "axe", chance = 22.4 },
		{ "ice rapier", chance = 11.2 },
		{ 3264, chance = 7.97 }, -- sword
		{ 282, chance = 3.03 }, -- giant shimmering pearl
		{ "green gem", chance = 2.86 },
		{ "glorious axe", chance = 2.64 },
		{ "green crystal shard", chance = 2.13 },
		{ "violet gem", chance = 1.56 },
		{ "two handed sword", chance = 1.49 },
		{ "blue gem", chance = 0.99 },
		{ "fur armor", chance = 0.95 },
		{ "blue robe", chance = 0.76 },
		{ "focus cape", chance = 0.08 },
	},

	resists = { physical = 20, fire = -40 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 200, 500 } },
		{ element = "physical", damage = { 100, 150 }, chance = 10, radius = 4, effect = "groundshaker" },
	},

	armor = 65, defense = 20, mitigation = 2.9,
	defenses = {
		{ heals = { 150, 200 }, chance = 10, effect = "blue magic" },
	},
})
