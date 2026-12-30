monster("Willi Wasp", {
	description = "a wasp",
	health = 250, experience = 250, speed = 135,
	outfit = { look = 44 },
	race = "venom",
	corpse = 5989,
	illusionable = true, reward_boss = true, pushes_items = false, pushes_creatures = false,

	boss = { number = 955, rank = "nemesis" },

	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 3031, count = 20 }, -- gold coin
		{ 5902, count = 3 }, -- honeycomb
		{ 3054, chance = 17.65 }, -- silver amulet
		{ "small topaz", chance = 8 }, -- ASSUMED(15.40): the chance
		{ 3032, chance = 5.88 }, -- small emerald
		{ 19083, chance = 5 }, -- silver raid token
	},

	resists = { earth = 100, fire = -10 },

	attacks = {
		{ "melee", skill = 30, attack = 30, every = 1.5, over_time = { condition = "poison", total = 25, every = 4 } },
	},

	armor = 10, defense = 10,
})
