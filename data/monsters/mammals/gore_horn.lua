local beast = {
	health = 20620, experience = 12595, speed = 191,
	outfit = { look = 1548, head = 85, body = 1, legs = 85, feet = 105, addons = 3 },
	corpse = 39283,

	bestiary = {
		number = 2266, class = "mammal", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Sparkling Pools",
	},

	prefers = { nearest = 100 },

	says = { "Rraaaaa!" },

	loot = {
		{ "Gore Horn", chance = 36.04 },
		{ "Crystal Coin", chance = 30.05 },
		{ "Big Bone", chance = 5.27 },
		{ 3097, chance = 3.59 }, -- Dwarven Ring
		{ "Metal Spats", chance = 3.1 },
		{ "Knight Legs", chance = 2.33 },
		{ "Diamond Sceptre", chance = 2.06 },
		{ "Doublet", chance = 1.39 },
		{ "Hammer of Wrath", chance = 1.07 },
	},

	resists = { physical = -10, energy = 30, earth = 50, fire = -10, ice = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1000 } },
		{ element = "energy", damage = { 450, 750 }, every = 3.5, chance = 20, length = 7, effect = "energy area" },
		{ element = "physical", damage = { 500, 900 }, every = 4.1, chance = 15, radius = 7, effect = "explosion" },
		{ element = "energy", damage = { 500, 850 }, every = 2.7, chance = 35, range = 1, missile = "energy" },
		{ "root", chance = 1 },
	},

	armor = 78, defense = 78, mitigation = 2.28,
}

monster("Gore Horn", beast)
monster("Gore Horn (Primal)", include("primal").beast(beast))
