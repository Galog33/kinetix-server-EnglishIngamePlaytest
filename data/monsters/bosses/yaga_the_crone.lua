monster("Yaga the Crone", {
	description = "Yaga the Crone",
	health = 620, experience = 375, speed = 120,
	outfit = { look = 54 },
	corpse = 18306,
	reward_boss = true, pushes_creatures = false,

	boss = { number = 427, rank = "nemesis" },

	retarget = { every = 5, chance = 8 },
	distance = 4,
	avoids = { "fire", "poison" },

	says = { "Where did I park my hut?", "You will taste so sweet!", "Hexipooh, bewitched are you!" },

	loot = {
		{ "cape", chance = 66 },
		{ "broom", chance = 62.5 },
		{ "cookie", chance = 62.5, count = 8 },
		{ "gold coin", chance = 29.17, count = 55 },
		{ "star herb", chance = 20.833 },
		{ 3012, chance = 20.833 }, -- wolf tooth chain
		{ "garlic necklace", chance = 8.333 },
		{ "spellbook of mind control", chance = 8.333 },
		{ "coat", chance = 4.17 },
		{ "necrotic rod", chance = 4.17 },
		{ "silver dagger", chance = 4.17 },
		{ "bag of apple slices", chance = 2.9 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = -1, energy = 100, earth = 1, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 50 } },
		{ element = "fire", damage = { 30, 50 }, every = 2.5, chance = 50, range = 5, effect = "burning", missile = "fire" },
		-- poison
		{ over_time = { condition = "poison", total = 10, every = 3 }, every = 3, chance = 13, range = 5, missile = "poison" },
		{ leaves = "fire field", chance = 13, range = 5, missile = "fire" },
	},

	armor = 15, defense = 20,
	defenses = {
		{ invisible = 10, chance = 18, effect = "red magic" },
		{ becomes = { monster = "green frog", lasts = 4 }, every = 4, chance = 9, effect = "red magic" },
	},
})
