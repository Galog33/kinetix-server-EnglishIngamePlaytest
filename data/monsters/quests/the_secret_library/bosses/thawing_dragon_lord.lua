monster("Thawing Dragon Lord", {
	health = 25000, experience = 2100, speed = 115,
	outfit = { look = 1077 },
	race = "fire",
	corpse = 28639,
	illusionable = true, reward_boss = true, pushes_creatures = false,

	boss = { number = 1585, rank = "bane" },

	retarget = false,
	prefers = { nearest = 100 },

	loot = {
		{ 9058, chance = 50, count = 4 }, -- gold ingot
		{ 7741, chance = 5.56 }, -- ice cube
		{ 7377, chance = 5.56 }, -- ice cream cone
		{ 14112, chance = 0.05 }, -- bar of gold
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ "ice crystal bomb", damage = { 600, 700 }, chance = 30 },
		{ "fire wave", damage = { 800, 1200 }, chance = 30 },
		{ slows = { by = 0.25, lasts = 60 }, every = 1, chance = 12, radius = 6, effect = "burning" },
		{ leaves = "fire field", every = 1, chance = 10, range = 7, radius = 4, missile = "fire", aim = "target" },
	},

	armor = 80, defense = 40,
})
