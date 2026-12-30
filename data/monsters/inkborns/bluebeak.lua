-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Bluebeak", {
	health = 2430, experience = 2330, speed = 120,
	outfit = { look = 1849 },
	race = "ink",
	corpse = 51505,

	bestiary = {
		number = 2673, class = "inkborn", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Book World.",
	},

	says = { "Shriiiiek!", "Screeech!", "Squawk!" },

	loot = {
		{ 3031, chance = 81.67, count = 100 }, -- gold coin
		{ 3035, chance = 62.14, count = 11 }, -- platinum coin
		{ "star ink", chance = 8.21 },
		{ "small sapphire", chance = 7.99, count = 2 },
		{ "paper boat", chance = 5.55 },
		{ "grapes", chance = 2, count = 3 },
		{ "blue crystal splinter", chance = 1.69 },
		{ "hailstorm rod", chance = 1.36 },
		{ "glacier shoes", chance = 0.68 },
		{ "blue crystal shard", chance = 0.54 },
		{ "glacier amulet", chance = 0.49 },
		{ "etcher", chance = 0.45 },
		{ "blue gem", chance = 0.44 },
	},

	resists = { energy = -5, fire = -5, holy = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 260 } },
		{ element = "ice", damage = { 110, 260 }, chance = 16, range = 7, radius = 2, effect = "ice area", missile = "ice", aim = "target" },
		{ element = "physical", damage = { 110, 250 }, chance = 14, length = 4, spread = 3, effect = "white sound" },
	},

	armor = 40, defense = 40, mitigation = 1.65,
})
