-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Crusader", {
	health = 3400, experience = 3300, speed = 120,
	outfit = { look = 1847, head = 95, legs = 43, feet = 78 },
	race = "ink",
	corpse = 51497,

	bestiary = {
		number = 2677, class = "inkborn", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Book World.",
	},

	says = { "Surrender or die!", "You will bleach out!", "The pen is *not* mightier than the sword!" },

	loot = {
		{ 3031, chance = 84.46, count = 100 }, -- gold coin
		{ 3035, chance = 62.91, count = 12 }, -- platinum coin
		{ "torn page", chance = 7.56 },
		{ "small topaz", chance = 6.61, count = 3 },
		{ "strong health potion", chance = 5.1 },
		{ 281, chance = 3.42 }, -- giant shimmering pearl
		{ "knight axe", chance = 3.36 },
		{ 51424, chance = 3 }, -- cookbook
		{ "ancient shield", chance = 1.43 },
		{ "warrior helmet", chance = 0.32 },
		{ "onyx chip", chance = 0.01 },
	},

	resists = { physical = 10, energy = 10, earth = -5, fire = 5, ice = -10, holy = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ element = "physical", damage = { 200, 575 }, chance = 14, length = 3, spread = 3, effect = "slash" },
		{ element = "death", damage = { 150, 475 }, chance = 14, range = 7, radius = 2, effect = "death area", missile = "sudden death", aim = "target" },
	},

	armor = 52, defense = 52, mitigation = 1.56,
})
