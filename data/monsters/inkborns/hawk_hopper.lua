-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Hawk Hopper", {
	health = 2180, experience = 2250, speed = 150,
	outfit = { look = 1858 },
	race = "ink",
	corpse = 51560,

	bestiary = {
		number = 2674, class = "inkborn", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Book World.",
	},

	distance = 4, flees_below = 200,

	says = { "Coo?", "Sniff, sniff.", "Chipper!" },

	loot = {
		{ 3031, chance = 94.72, count = 100 }, -- gold coin
		{ 3035, chance = 71.19, count = 12 }, -- platinum coin
		{ "pressed flower", chance = 7.57 },
		{ "earth arrow", chance = 7.27, count = 10 },
		{ "small topaz", chance = 6.05, count = 3 },
		{ "rainbow quartz", chance = 5, count = 3 },
		{ 3578, chance = 2.77, count = 2 }, -- fish
		{ "opal", chance = 2.61 },
		{ "royal star", chance = 1.86, count = 3 },
		{ 3595, chance = 1.4, count = 5 }, -- carrot
		{ "butterfly ring", chance = 0.51 },
		{ "etcher", chance = 0.51 },
		{ "elvish bow", chance = 0.3 },
	},

	resists = { physical = -5, energy = 10, earth = 15, fire = -10, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 180 } },
		{ element = "physical", damage = { 110, 250 }, chance = 20, range = 7, effect = "explosion hit", missile = "small stone" },
		{ element = "earth", damage = { 90, 210 }, chance = 14, range = 7, radius = 2, effect = "small plants", missile = "small earth", aim = "target" },
	},

	armor = 36, defense = 36, mitigation = 1.48,
})
