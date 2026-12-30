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
		{ "crystal coin", chance = 49.6 },
		{ "unstable darklight matter", chance = 8.154 },
		{ "darklight core", chance = 8.05 },
		{ "ultimate health potion", chance = 5.898, count = 6 },
		{ "darklight matter", chance = 4.14 },
		{ 3039, chance = 2.65 }, -- red gem
		{ 23544, chance = 1.1 }, -- collar of red plasma
		{ "shadow sceptre", chance = 0.627 },
		{ "rubber cap", chance = 0.529 },
		{ "green gem", chance = 0.348 },
	},

	resists = { physical = -10, energy = 40, earth = -10, fire = -20, ice = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1100 } },
		{ element = "energy", damage = { 1400, 1800 }, every = 2.5, chance = 15, radius = 5, effect = "purple smoke", aim = "target" },
		{ element = "physical", damage = { 1500, 1600 }, every = 2.5, chance = 20, radius = 5, effect = "ghostly bite", aim = "target" },
		{ element = "energy", damage = { 1400, 1650 }, chance = 20, length = 8, spread = 3, effect = "electric spark" },
		{ "largeredring", damage = { 800, 1500 }, chance = 15 },
		{ "darkfield", chance = 10, range = 7 },
	},

	armor = 98, defense = 98, mitigation = 5.26,
})
