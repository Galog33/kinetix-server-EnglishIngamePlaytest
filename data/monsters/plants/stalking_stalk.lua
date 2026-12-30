local beast = {
	health = 17100, experience = 12440, speed = 190,
	outfit = { look = 1554, head = 85, body = 1, legs = 85, feet = 105, addons = 3 },
	corpse = 39307,

	bestiary = {
		number = 2272, class = "plant", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Monster Graveyard",
	},

	prefers = { nearest = 100 },
	distance = 2,

	says = { "Sizzzle..." },

	loot = {
		{ "Stalking Seeds", chance = 21.52, count = 3 },
		{ "Crystal Coin", chance = 16.57, count = 3 },
		{ "Small Diamond", chance = 7.14, count = 3 },
		{ "Green Crystal Fragment", chance = 5.03 },
		{ "Dragon Necklace", chance = 4.54 },
		{ "Opal", chance = 3.96, count = 2 },
		{ "Magma Coat", chance = 2.16 },
		{ "Bow", chance = 2 },
		{ "Green Gem", chance = 1.78 },
		{ "Warrior's Axe", chance = 1.7 },
		{ "Muck Rod", chance = 1.31 },
	},

	resists = { physical = -10, energy = -15, earth = 25, fire = 25, ice = -10, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 }, effect = "biting plant" },
		{ element = "fire", damage = { 800, 1050 }, every = 4, chance = 40, range = 7, effect = "burning", missile = "fire" },
		{ element = "earth", damage = { 850, 1130 }, every = 2.9, chance = 25, radius = 4, effect = "plant attack" },
	},

	armor = 76, defense = 110, mitigation = 3.36,
}

monster("Stalking Stalk", beast)
monster("Stalking Stalk (Primal)", include("primal").beast(beast))
