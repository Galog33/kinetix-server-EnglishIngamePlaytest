-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Lion Hydra", {
	health = 2760, experience = 2600, speed = 115,
	outfit = { look = 1859 },
	race = "ink",
	corpse = 51564,

	bestiary = {
		number = 2678, class = "inkborn", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Book World.",
	},

	says = { "Roarrr!", "Roar-hiss ... hiss ... roarrr!", "Hissss!" },

	loot = {
		{ 3031, chance = 82.18, count = 100 }, -- gold coin
		{ 3035, chance = 64.48, count = 11 }, -- platinum coin
		{ "sealing wax", chance = 7.61 },
		{ 3582, chance = 3.67, count = 2 }, -- ham
		{ "small diamond", chance = 3.14, count = 2 },
		{ "silver brooch", chance = 2.41 },
		{ "hydra head", chance = 2.22 },
		{ "onyx chip", chance = 1.58 },
		{ "titan axe", chance = 1.26 },
		{ "sacred tree amulet", chance = 0.79 },
		{ "gold ingot", chance = 0.19 },
		{ "medusa shield", chance = 0.16 },
	},

	resists = { earth = -5, holy = -5, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 280 } },
		{ element = "earth", damage = { 120, 290 }, chance = 16, length = 5, spread = 3, effect = "green rings" },
		{ element = "holy", damage = { 110, 270 }, chance = 14, range = 7, radius = 2, effect = "holy area", missile = "holy", aim = "target" },
		{ element = "physical", damage = { 110, 260 }, chance = 12, radius = 3, effect = "red sound" },
	},

	armor = 42, defense = 42, mitigation = 1.82,
})
