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
		{ 9058, chance = 43, count = 5 }, -- gold ingot
		{ 7441, chance = 1.3 }, -- ice cube
		{ 7377, chance = 2.4, count = 3 }, -- ice cream cone
		{ 14112, chance = 6.5 }, -- bar of gold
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
