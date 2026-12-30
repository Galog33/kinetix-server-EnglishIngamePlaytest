-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Ink Splash", {
	health = 1950, experience = 1450, speed = 190,
	outfit = { look = 1064 },
	race = "ink",
	corpse = 28601,
	prey = false,

	bestiary = {
		number = 2639, class = "inkborn", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Fields of Glory.",
	},

	loot = {
		{ 3035, chance = 64.39, count = 9 }, -- platinum coin
		{ 3031, chance = 59.22, count = 100 }, -- gold coin
		{ "star ink", chance = 6.35 },
		{ "poisonous slime", chance = 4.27 },
		{ 3509, chance = 3.35 }, -- inkwell
		{ 28568, chance = 3 }, -- inkwell
		{ 281, chance = 2.65 }, -- giant shimmering pearl
		{ "black pearl", chance = 0.95 },
		{ "candlestick", chance = 0.72 },
		{ "terra legs", chance = 0.42 },
		{ "terra mantle", chance = 0.35 },
		{ "terra hood", chance = 0.32 },
		{ "terra boots", chance = 0.3 },
		{ "terra amulet", chance = 0.2 },
	},

	resists = { physical = 10, energy = -10, earth = 15, fire = -5, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 208 } },
		{ element = "physical", damage = { 90, 235 }, chance = 15, range = 7, radius = 2, effect = "black blood", missile = "death", aim = "target" },
		{ element = "earth", damage = { 90, 250 }, chance = 15, radius = 3, effect = "green rings" },
	},

	armor = 36, defense = 36, mitigation = 1.56,
})
