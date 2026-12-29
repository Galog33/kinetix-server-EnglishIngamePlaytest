local beast = {
	health = 22300, experience = 12129, speed = 179,
	outfit = { look = 1550, head = 85, body = 1, legs = 85, feet = 105, addons = 3 },
	corpse = 39291,

	bestiary = {
		number = 2268, class = "reptile", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Sparkling Pools",
	},

	prefers = { nearest = 100 },

	says = { "Shllpp..." },

	loot = {
		{ "Emerald Tortoise Shell", chance = 28.59 },
		{ "Crystal Coin", chance = 15.52, count = 3 },
		{ "Great Spirit Potion", chance = 13.36, count = 2 },
		{ "Blue Crystal Shard", chance = 4.03 },
		{ "Green Crystal Fragment", chance = 3.95 },
		{ "Violet Gem", chance = 3.95 },
		{ "Red Crystal Fragment", chance = 3.35 },
		{ "Yellow Gem", chance = 3.32 },
		{ "White Pearl", chance = 3.24 },
		{ "Green Crystal Shard", chance = 2.9 },
		{ "Green Gem", chance = 2.87 },
		{ "Orichalcum Pearl", chance = 2.64, count = 2 },
		{ 282, chance = 2.42 }, -- Giant Shimmering Pearl (Green)
		{ 3039, chance = 2.42 }, -- Red Gem
		{ "Black Pearl", chance = 2.16, count = 2 },
	},

	resists = { physical = 20, energy = 10, earth = 10, fire = 10, ice = 10, holy = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1250 } },
		{ "energy chain", damage = { 750, 1000 }, every = 5, chance = 37, range = 3 },
		{ element = "energy", damage = { 500, 600 }, every = 2.7, chance = 35, range = 5, missile = "energy" },
		{ "emerald tortoise large ring", damage = { 550, 1000 }, every = 3.5, chance = 35 },
		{ "emerald tortoise small ring", damage = { 550, 700 }, every = 4.5, chance = 20 },
		{ "emerald tortoise small explosion", damage = { 400, 600 }, every = 3.8, chance = 30 },
		{ element = "energy", damage = { 450, 750 }, every = 4.1, chance = 30, radius = 3, effect = "blue spark" },
	},

	armor = 97, defense = 110, mitigation = 2.57,
}

monster("Emerald Tortoise", beast)
monster("Emerald Tortoise (Primal)", include("primal").beast(beast))
