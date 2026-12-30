local beast = {
	health = 16850, experience = 14160, speed = 215,
	outfit = { look = 1559, head = 85, body = 1, legs = 85, feet = 105, addons = 3 },
	corpse = 39327,

	bestiary = {
		number = 2277, class = "mammal", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Sparkling Pools",
	},

	prefers = { nearest = 100 },
	distance = 3,

	says = { "Shwooosh!" },

	loot = {
		{ "Crystal Coin", chance = 20.7, count = 2 },
		{ "Gorerilla Mane", chance = 19.89 },
		{ "Gorerilla Tail", chance = 17.06 },
		{ "Ultimate Mana Potion", chance = 11.21, count = 3 },
		{ "Doublet", chance = 5.88 },
		{ "Magma Coat", chance = 2.44 },
		{ "Black Pearl", chance = 0.5, count = 2 },
		{ "Crystal Crossbow", chance = 0.11 },
		{ "Composite Hornbow", chance = 0.03 },
		{ "Ornate Crossbow", chance = 0.03 },
	},

	resists = { physical = 30, fire = 20, ice = -5, holy = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 950 } },
		{ element = "physical", damage = { 300, 750 }, every = 2.2, chance = 60, range = 7, missile = "large rock" },
		{ element = "fire", damage = { 650, 850 }, every = 3.1, chance = 35, range = 7, radius = 3, effect = "fire attack", missile = "fire", aim = "target" },
		{ "gorerilla large ring", damage = { 600, 1000 }, every = 3.5, chance = 35 },
		{ "gorerilla small ring", damage = { 600, 1000 }, every = 3.8, chance = 20 },
	},

	armor = 76, defense = 76, mitigation = 3.17,
}

monster("Gorerilla", beast)
monster("Gorerilla (Primal)", include("primal").beast(beast))
