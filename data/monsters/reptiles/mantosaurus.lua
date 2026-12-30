local beast = {
	health = 19400, experience = 12440, speed = 205,
	outfit = { look = 1556, head = 85, body = 1, legs = 85, feet = 105, addons = 3 },
	corpse = 39315,

	bestiary = {
		number = 2274, class = "reptile", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Crystal Enigma",
	},

	prefers = { nearest = 100 },

	says = { "Klkkk... Klkkk..." },

	loot = {
		{ "Crystal Coin", chance = 25.64, count = 2 },
		{ "Mantosaurus Jaw", chance = 19.12 },
		{ "Ultimate Mana Potion", chance = 9.66, count = 3 },
		{ "Silver Brooch", chance = 3.92 },
		{ "Red Crystal Fragment", chance = 3.57 },
		{ "Cyan Crystal Fragment", chance = 3.01 },
		{ "Green Crystal Shard", chance = 3.01 },
		{ "Coral Brooch", chance = 2.42 },
		{ 3007, chance = 1.43 }, -- Crystal Ring
		{ "Gold Ring", chance = 1.37 },
		{ "Amulet of Loss", chance = 0.17 },
	},

	resists = { physical = -10, energy = 10, earth = 5, ice = -15, holy = -15, death = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1000 } },
		{ element = "physical", damage = { 750, 1100 }, every = 3.5, chance = 47, radius = 4, effect = "yellow smoke" },
		{ element = "earth", damage = { 550, 800 }, every = 2.5, chance = 31, radius = 4, effect = "poison hit", aim = "target" },
		{ "mantosaurus ring", damage = { 500, 700 }, every = 4, chance = 25, range = 4 },
	},

	armor = 65, defense = 110, mitigation = 2.85,
}

monster("Mantosaurus", beast)
monster("Mantosaurus (Primal)", include("primal").beast(beast))
