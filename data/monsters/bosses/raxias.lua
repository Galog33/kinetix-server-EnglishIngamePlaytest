monster("Raxias", {
	health = 1100, experience = 900, speed = 25,
	outfit = { look = 980, head = 79, body = 95, legs = 81, feet = 79 },
	corpse = 25814,
	reward_boss = true,

	boss = { number = 1624, rank = "nemesis" },

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "This is a nightmare and you won't wake up!", "This was your last chance!", "Blood, fight and rage!" },

	loot = {
		{ "gold coin", count = 60 },
		{ "gold coin", count = 40 },
		{ "cave turnip", chance = 20, count = 2 }, -- ASSUMED(15.40): the chance
		{ "fairy wings", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "small stone", chance = 14, count = { 2, 5 } }, -- ASSUMED(15.40): the chance
		{ "great health potion", chance = 10, count = { 2, 2 } }, -- ASSUMED(15.40): the chance
		{ "leaf star", chance = 8.7, count = { 2, 6 } }, -- ASSUMED(15.40): the chance
		{ "small enchanted sapphire", chance = 7 }, -- ASSUMED(15.40): the chance
		{ "strong health potion", chance = 6.8, count = 2 }, -- ASSUMED(15.40): the chance
		{ "dark mushroom", chance = 6.8 }, -- ASSUMED(15.40): the chance
		{ "goat grass", chance = 5.2 }, -- ASSUMED(15.40): the chance
		{ "prismatic quartz", chance = 2.3 }, -- ASSUMED(15.40): the chance
		{ "wood cape", chance = 1.3 }, -- ASSUMED(15.40): the chance
		{ "panpipes", chance = 0.72 }, -- ASSUMED(15.40): the chance
		{ "shimmering beetles", chance = 0.59 }, -- ASSUMED(15.40): the chance
		{ "leaf legs", chance = 0.49 }, -- ASSUMED(15.40): the chance
	},

	resists = { ice = -1 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "physical", damage = { 0, 180 }, every = 1, chance = 15, range = 7, effect = "poff", missile = "snowball" },
		{ element = "energy", damage = { 0, 175 }, every = 1, chance = 12, length = 3, spread = 3, effect = "poff" },
	},

	armor = 28, defense = 33,
})
