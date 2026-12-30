monster("Ekatrix", {
	description = "Ekatrix",
	health = 500, experience = 200, speed = 51,
	outfit = { look = 54 },
	corpse = 18254,
	illusionable = true, reward_boss = true, pushes_creatures = false,

	boss = { number = 1140, rank = "archfoe" },

	distance = 4, flees_below = 30,
	avoids = { "fire", "poison" },

	loot = {
		{ "gold coin", count = 60 },
		{ "witch broom" },
		{ "cape", chance = 64.5 },
		{ 3012, chance = 41.67 }, -- wolf tooth chain
		{ "broom", chance = 37.5 },
		{ "coat", chance = 37.5 },
		{ "cookie", chance = 25, count = 10 },
		{ "star herb", chance = 11.333 },
		{ "silver dagger", chance = 11 }, -- ASSUMED(15.40): the chance
		{ "bag of apple slices", chance = 2.94 },
		{ "necrotic rod", chance = 2.94 },
		{ "garlic necklace", chance = 2.6 }, -- ASSUMED(15.40): the chance
		{ 3049, chance = 1.5 }, -- stealth ring. ASSUMED(15.40): the chance
	},

	resists = { energy = 100, earth = 20 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 20 } },
		{ element = "fire", damage = { 30, 60 }, chance = 20, range = 5, effect = "burning", missile = "fire" },
		{ leaves = "fire field", chance = 10, range = 5, radius = 1, missile = "fire", aim = "target" },
	},

	armor = 10, defense = 10,
})
