-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Iks Pututu.
monster("Tropical Desolator", {
	description = "Tropical Desolator",
	health = 20500, experience = 23000, speed = 150,
	outfit = { look = 1589, addons = 3 },
	corpse = 42061,
	prey = false,

	boss = { number = 2683, rank = "archfoe" },

	says = {
		"NAAARRRGH!!!",
		"OOOMPH!!!",
	},

	loot = {
		{ "platinum coin", chance = 86, count = 93 }, -- ASSUMED(15.40): the chance
		{ 3587, chance = 30, count = 5 }, -- banana. ASSUMED(15.40): the chance
		{ "melon", chance = 21, count = 6 }, -- ASSUMED(15.40): the chance
		{ "gold ingot", chance = 10, count = 2 }, -- ASSUMED(15.40): the chance
		{ 23543, chance = 8.3 }, -- collar of green plasma. ASSUMED(15.40): the chance
		{ "white pearl", chance = 7.4, count = 6 }, -- ASSUMED(15.40): the chance
		{ 23544, chance = 6.6 }, -- collar of red plasma. ASSUMED(15.40): the chance
		{ "green crystal shard", chance = 6.4, count = 4 }, -- ASSUMED(15.40): the chance
		{ 3039, chance = 6.1, count = 2 }, -- red gem. ASSUMED(15.40): the chance
		{ 281, chance = 6 }, -- giant shimmering pearl. ASSUMED(15.40): the chance
		{ "black pearl", chance = 5.8, count = 6 }, -- ASSUMED(15.40): the chance
		{ 23542, chance = 5.2 }, -- collar of blue plasma. ASSUMED(15.40): the chance
		{ "green gem", chance = 5, count = 2 }, -- ASSUMED(15.40): the chance
		{ "rainbow quartz", chance = 3.7, count = 5 }, -- ASSUMED(15.40): the chance
		{ "opal", chance = 3.4, count = 6 }, -- ASSUMED(15.40): the chance
		{ "proficiency catalyst", chance = 1 }, -- ASSUMED(15.40): the chance
		{ "etcher", chance = 0.51 }, -- ASSUMED(15.40): the chance
		{ 50152, chance = 0.31 }, -- collar of orange plasma. ASSUMED(15.40): the chance
		{ 51656, chance = 0.3 }, -- scallop shell. ASSUMED(15.40): the chance
	},

	resists = { physical = -5, earth = 5, fire = -10, ice = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "physical", damage = { 400, 750 }, chance = 16, range = 7, radius = 3, effect = "explosion hit", missile = "large rock", aim = "target" },
		{ element = "earth", damage = { 400, 700 }, chance = 14, length = 5, spread = 3, effect = "big plants" },
	},

	armor = 70, defense = 70, mitigation = 1.87,
})
