local beast = {
	health = 17300, experience = 12830, speed = 225,
	outfit = { look = 1549, head = 85, body = 1, legs = 85, feet = 105, addons = 3 },
	corpse = 39287,

	bestiary = {
		number = 2267, class = "mammal", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Sparkling Pools",
	},

	prefers = { nearest = 100 },

	says = { "Fchhhhhh!" },

	loot = {
		{ "Sabretooth Fur", chance = 23.64 },
		{ "Crystal Coin", chance = 23.35, count = 2 },
		{ "Elven Amulet", chance = 5.01 },
		{ "Wand of Inferno", chance = 4.72 },
		{ "Dragon Necklace", chance = 3.85 },
		{ "Magma Coat", chance = 3.82 },
		{ "Sacred Tree Amulet", chance = 2.73 },
		{ "Fire Sword", chance = 2.65 },
		{ "Wand of Dragonbreath", chance = 2.33 },
		{ "Metal Spats", chance = 2.26 },
	},

	resists = { physical = -10, energy = 10, earth = -10, fire = -10, ice = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1100 } },
		{ "sabretooth wave", damage = { 600, 1000 }, every = 5, chance = 35 },
		{ element = "physical", damage = { 800, 1500 }, every = 3.5, chance = 30, range = 1, effect = "big scratch" },
		{ element = "fire", damage = { 900, 1350 }, every = 2.7, chance = 35, range = 1 },
	},

	armor = 63, defense = 110, mitigation = 2.58,
}

monster("Sabretooth", beast)
monster("Sabretooth (Primal)", include("primal").beast(beast))
