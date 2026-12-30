monster("Bony Sea Devil", {
	health = 24000, experience = 17328, speed = 220,
	outfit = { look = 1294 },
	race = "undead",
	corpse = 33797,
	light = { level = 4, color = 143 },
	pushes_creatures = false,

	bestiary = {
		number = 1926, class = "undead", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Ebb and Flow.",
	},

	retarget = false,
	flees_below = 10,

	says = { "Bling.", "Clank." },

	loot = {
		{ "crystal coin", chance = 35.8 },
		{ "ultimate health potion", chance = 22.001, count = 6 },
		{ "gold ingot", chance = 16.995 },
		{ 282, chance = 10.995 }, -- giant shimmering pearl
		{ 281, chance = 9.88 }, -- giant shimmering pearl
		{ "jaws", chance = 4 },
		{ "northwind rod", chance = 3.8 },
		{ 33929, chance = 3.69 }, -- rod
		{ "rainbow quartz", chance = 2.994, count = 3 },
		{ "onyx chip", chance = 2.76 },
		{ "hailstorm rod", chance = 2.65 },
		{ "violet gem", chance = 2.13 },
		{ "green crystal fragment", chance = 2.03 },
		{ "underworld rod", chance = 2 },
		{ "wand of voodoo", chance = 1.46 },
		{ "glacial rod", chance = 1.367 },
		{ "goblet of gloom", chance = 0.994 },
		{ "glacier kilt", chance = 0.994 },
		{ "skullcracker armor", chance = 0.572 },
		{ "stone skin amulet", chance = 0.407 },
		{ "bag you desire", chance = 0.0044 }, -- ASSUMED(15.40): the chance
	},

	resists = { earth = 40, fire = -5, ice = 60, holy = -10, death = 5 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 900 } },
		{ element = "earth", damage = { 900, 1350 }, chance = 15, length = 5, spread = 3, effect = "groundshaker" },
		{ element = "energy", damage = { 700, 1000 }, chance = 10, radius = 7, effect = "big clouds" },
		{ element = "ice", damage = { 950, 1260 }, chance = 20, range = 7, effect = "ice attack", missile = "snowball" },
		{ element = "ice", damage = { 950, 1100 }, chance = 25, range = 7, radius = 5, effect = "ice area", missile = "ice", aim = "target" },
		{ "ice chain", damage = { 1100, 1300 }, chance = 15, range = 7 },
		{ frightens = 6, chance = 1 },
		{ "destroy magic walls", every = 1, chance = 30 },
	},

	armor = 100, defense = 100, mitigation = 5.36,
})
