monster("Barbarian Brutetamer", {
	health = 145, experience = 90, speed = 89,
	outfit = { look = 264, head = 78, body = 97, legs = 95, feet = 121 },
	corpse = 18058,
	pushes_creatures = false,

	bestiary = {
		number = 332, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Krimhorn, Bittermor, Ragnir, and Fenrock.",
	},

	retarget = false,
	distance = 4, flees_below = 10,
	avoids = { "fire", "energy", "poison" },

	says = {
		"To me, creatures of the wild!",
		"My instincts tell me about your cowardice.",
		"Feel the power of the beast!",
	},

	loot = {
		{ 2824, chance = 4.75 }, -- book
		{ "gold coin", chance = 90.23, count = 15 },
		{ 3289, chance = 6.55 }, -- staff
		{ "chain armor", chance = 9.3 },
		{ "corncob", chance = 10.94, count = 2 },
		{ "hunting spear", chance = 5.2 },
		{ "fur bag", chance = 7.59 },
		{ "brutetamer's staff", chance = 0.34 },
		{ "fur boots", chance = 0.17 },
		{ "mammoth fur cape", chance = 0.15 },
		{ "mammoth fur shorts", chance = 0.09 },
		{ "mana potion", chance = 0.58 },
	},

	resists = { physical = -10, energy = 20, ["life drain"] = 100, ice = 50, holy = 10, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 20 } },
		{ element = "physical", damage = { 0, 34 }, chance = 20, range = 7, radius = 1, missile = "snowball", aim = "target" },
		{ "barbarian brutetamer skill reducer", chance = 15, range = 5 },
	},

	armor = 8, mitigation = 0.56,
	defenses = {
		{ heals = { 50, 80 }, chance = 40, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "War Wolf", chance = 10 },
	},
})
