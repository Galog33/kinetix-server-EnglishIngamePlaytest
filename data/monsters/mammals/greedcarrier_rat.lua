-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Greedcarrier Rat", {
	health = 3300, experience = 3300, speed = 130,
	outfit = { look = 1994 },
	corpse = 55889,

	bestiary = {
		number = 2897, class = "mammal", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Rattica Outskirts, Rattica Underbelly, Rattica Warrens.",
	},

	distance = 4,

	says = { "Mine! No, mine!", "<Squeak!> <Squeak!>", "<Grrrrrk!>" },

	loot = {
		{ 3035, count = { 4, 7 } }, -- platinum coin
		{ "rat teeth", chance = 5.6 },
		{ "rat ears", chance = 3.83 },
		{ "small amethyst", chance = 2.28, count = { 2, 4 } },
		{ "gold ingot", chance = 0.81 },
		{ "rat tail", chance = 0.66 },
		{ "warrior helmet", chance = 0.52 },
		{ "warrior's shield", chance = 0.37 },
		{ "warrior's axe", chance = 0.22 },
	},

	resists = { physical = -10, earth = -10, ice = 25, holy = 25, death = 25 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 220 } },
		{ element = "physical", damage = { 160, 360 }, chance = 20, range = 7, effect = "explosion hit", missile = "throwing knife" },
		{ element = "death", damage = { 160, 350 }, chance = 14, range = 7, radius = 2, effect = "death area", missile = "sudden death", aim = "target" },
	},

	armor = 35, defense = 35, mitigation = 1.56,
})
