-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Headwalker", {
	health = 2460, experience = 2250, speed = 165,
	outfit = { look = 1856, head = 94, body = 80, legs = 97, feet = 42 },
	race = "ink",
	corpse = 51552,

	bestiary = {
		number = 2672, class = "inkborn", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Book World.",
	},

	says = { "Too ... much ... knowledge ...", "Knowledge is power!", "I will drink your thoughts!" },

	loot = {
		{ 3031, chance = 94.75, count = 100 }, -- gold coin
		{ 3035, chance = 68, count = 12 }, -- platinum coin
		{ "torn page", chance = 6.9 },
		{ 281, chance = 4.5 }, -- giant shimmering pearl
		{ "book with an hourglass", chance = 4.39 },
		{ "white pearl", chance = 3.83 },
		{ "strong health potion", chance = 3.26 },
		{ "protection amulet", chance = 2.32 },
		{ "black pearl", chance = 1.21 },
		{ "blank imbuement scroll", chance = 0.59 },
		{ 3052, chance = 0.32 }, -- life ring
	},

	resists = { energy = 15, earth = -5, ice = -5, holy = -5, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 } },
		{ element = "energy", damage = { 110, 260 }, chance = 16, range = 7, radius = 2, effect = "energy area", missile = "energy ball", aim = "target" },
		{ element = "mana drain", damage = { 50, 130 }, chance = 12, range = 7, effect = "energy loss", missile = "energy" },
		{ drunk = 5, chance = 10, length = 4, effect = "white sound" },
	},

	armor = 38, defense = 38, mitigation = 1.52,
})
