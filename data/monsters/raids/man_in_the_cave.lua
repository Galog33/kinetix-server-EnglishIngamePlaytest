monster("Man in the Cave", {
	description = "man in the cave",
	health = 485, experience = 777, speed = 105,
	outfit = { look = 128, head = 77, body = 59, legs = 20, feet = 76, addons = 1 },
	corpse = 18165,
	reward_boss = true, pushes_creatures = false,

	boss = { number = 338, rank = "nemesis" },

	retarget = { every = 5, chance = 8 },
	flees_below = 50,
	avoids = { "fire", "energy", "poison" },

	says = {
		"I will rope you up! All of you!",
		"Have you seen my old pal Frack?",
		"A MIC to rule them all!",
		"Let me put my rope around your neck!",
	},
	shouts = { "THE MONKS ARE MINE!" },

	loot = {
		{ 3003, count = 3 }, -- rope
		{ 7386, chance = 38 }, -- mercenary sword
		{ "brown bread", chance = 30 }, -- ASSUMED(15.40): the chance
		{ 5913, chance = 30 }, -- brown piece of cloth
		{ 3031, chance = 30, count = 39 }, -- gold coin
		{ 7458, chance = 15 }, -- fur cap
		{ "mammoth fur cape", chance = 11 }, -- ASSUMED(15.40): the chance
		{ 7290, chance = 8 }, -- shard
	},

	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 62 } },
		{ element = "physical", damage = { 0, 95 }, chance = 20, range = 7, missile = "small stone" },
	},

	armor = 15, defense = 15, mitigation = 1.59,
	defenses = {
		{ hastens = { by = 0.25, lasts = 4 }, chance = 12, effect = "red magic" },
		{ heals = { 10, 50 }, chance = 25, effect = "blue magic" },
	},

	summons = {
		most = 5,
		{ "Monk", chance = 20, most = 2 },
	},
})
