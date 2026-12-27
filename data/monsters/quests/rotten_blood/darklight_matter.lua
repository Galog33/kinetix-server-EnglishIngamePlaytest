monster("Darklight Matter", {
	health = 30150, experience = 20680, speed = 230,
	outfit = { look = 1624 },
	race = "venom",
	corpse = 43571,
	pushes_creatures = false,

	bestiary = {
		number = 2380, class = "slime", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Darklight Core.",
	},

	retarget = false,
	steady = 85,
	avoids = { "fire", "energy" },

	says = { "*twiggle*", "SSSSHRRR..." },

	loot = {
		{ "crystal coin", chance = 10.58 },
		{ "unstable darklight matter", chance = 8.154 },
		{ "darklight core", chance = 11.598 },
		{ "ultimate health potion", chance = 5.898, count = 6 },
		{ 3039, chance = 1.287 }, -- red gem
		{ "darklight matter", chance = 7.964 },
		{ "rubber cap", chance = 6.462 },
		{ 23544, chance = 3.15 }, -- collar of red plasma
		{ "green gem", chance = 3.15 },
		{ "shadow sceptre", chance = 3.15 },
	},

	resists = { physical = -10, energy = 40, earth = -10, fire = -20, ice = 20 },

	attacks = {
		{ "melee", damage = { 0, 1100 } },
		{ element = "energy", damage = { 1400, 1800 }, every = 2.5, chance = 15, radius = 5, effect = "purple smoke", aim = "target" },
		{ element = "physical", damage = { 1500, 1600 }, every = 2.5, chance = 20, radius = 5, effect = "ghostly bite", aim = "target" },
		{ element = "energy", damage = { 1400, 1650 }, chance = 20, length = 8, spread = 3, effect = "electric spark" },
		{ "largeredring", damage = { 800, 1500 }, chance = 15 },
		{ "darkfield", chance = 10, range = 7 },
	},

	armor = 98, defense = 98, mitigation = 3.28,
})
