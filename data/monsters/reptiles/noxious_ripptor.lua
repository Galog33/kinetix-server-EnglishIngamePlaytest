local beast = {
	health = 22700, experience = 14180, speed = 180,
	outfit = { look = 1558, head = 85, body = 1, legs = 85, feet = 105, addons = 3 },
	corpse = 39323,

	bestiary = {
		number = 2276, class = "reptile", kills = { 50, 500, 5000 }, points = 100, stars = 5,
		places = "Crystal Enigma",
	},

	prefers = { nearest = 100 },

	says = { "Krccchht!" },

	loot = {
		{ "Crystal Coin", chance = 26.77, count = 2 },
		{ "Ripptor Scales", chance = 12.85, count = 2 },
		{ "Ultimate Health Potion", chance = 10.57, count = 2 },
		{ "Ripptor Claw", chance = 8.28, count = 2 },
		{ "Serpent Sword", chance = 1.44 },
		{ "Sacred Tree Amulet", chance = 1.36 },
		{ "Muck Rod", chance = 1.29 },
		{ "Terra Legs", chance = 0.75 },
		{ "Wooden Spellbook", chance = 0.45 },
	},

	resists = { physical = 20, energy = 10, earth = 10, ice = -10, holy = -10, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1350 } },
		{ element = "earth", damage = { 1100, 1700 }, every = 2.5, chance = 40, range = 1, radius = 1, effect = "poison area", missile = "poison", aim = "target" },
		{ "noxious ripptor wave", damage = { 450, 750 }, every = 4.5, chance = 30 },
	},

	armor = 82, defense = 110, mitigation = 3.5,
}

monster("Noxious Ripptor", beast)
monster("Noxious Ripptor (Primal)", include("primal").beast(beast))
