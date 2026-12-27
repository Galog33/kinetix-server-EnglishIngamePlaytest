monster("Arctic Faun", {
	health = 300, experience = 300, speed = 105,
	outfit = { look = 980, head = 85, feet = 85 },
	corpse = 28811,
	pushes_items = false, prey = false,

	bestiary = {
		number = 1626, class = "fey", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "Arctic Faun's Island.",
	},

	retarget = { every = 5, chance = 8 },
	avoids = { "fire", "energy", "poison" },

	says = { "Dance with me!", "In vino veritas! Hahaha!", "Wine, women and song!" },

	loot = {
		{ "gold coin", count = 105 },
		{ "dandelion seeds", chance = 14.87 },
		{ "strong health potion", chance = 11.76 },
		{ "fresh fruit", chance = 10.29 },
		{ "shimmering beetles", chance = 9.33 },
		{ "leaf star", chance = 8.72, count = 3 },
		{ "goat grass", chance = 7.28 },
		{ "cookie", chance = 6.15, count = 5 },
		{ "grapes", chance = 5.4 },
		{ "rainbow quartz", chance = 5.26, count = 2 },
		{ "small stone", chance = 5.26, count = 2 },
		{ "panpipes", chance = 4.51 },
		{ "great health potion", chance = 3.59 },
		{ "wood cape", chance = 0.82 },
		{ "leaf legs", chance = 0.34 },
		{ "wooden spellbook", chance = 0.21 },
		{ 5792, chance = 0.14 }, -- die
	},

	resists = { physical = 10, energy = -10, earth = 70, fire = -15, ice = 80, holy = 30, death = 20 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "physical", damage = { 0, 180 }, every = 1, chance = 15, range = 7, effect = "poff", missile = "snowball" },
		{ element = "energy", damage = { 0, 175 }, every = 1, chance = 12, length = 3, effect = "poff" },
	},

	armor = 30, defense = 30, mitigation = 0.83,
})
