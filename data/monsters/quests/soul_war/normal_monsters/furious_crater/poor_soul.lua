monster("Poor Soul", {
	health = 500, experience = 0, speed = 140,
	outfit = { look = 1296 },
	race = "undead",
	corpse = 33891, -- some mortal essence, which feeds the greedy maw: no body, so the loot below never falls

	retarget = { every = 4, chance = 5 },
	prefers = { nearest = 60, weakest = 10, most_harmful = 10, random = 20 },

	says = { "I have a head start.", "Look into my eyes! No, the other ones!", "The mirrors can't contain the night!" },

	loot = {
		{ "crystal coin", chance = 70.54 },
		{ "ultimate health potion", chance = 12.22, count = 7 },
		{ "violet gem", chance = 4.56 },
		{ "green gem", chance = 5.76 },
		{ "blue gem", chance = 4.96 },
		{ "northwind rod", chance = 5.92 },
		{ "sacred tree amulet", chance = 5.52 },
		{ 33933, chance = 7.92 }, -- apron
		{ 3067, chance = 7.22 }, -- hailstorm rod
		{ "glacier shoes", chance = 2.52 },
		{ "glacier robe", chance = 2.22 },
		{ "stone skin amulet", chance = 5.92 },
		{ 23533, chance = 4.892 }, -- ring of red plasma
		{ 33932, chance = 3.52 }, -- head
		{ "glacial rod", chance = 0.62 },
		{ 34024, chance = 0.65 }, -- gruesome fan
	},

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = -100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 250, 450 } },
	},

	armor = 105, defense = 90,
})
