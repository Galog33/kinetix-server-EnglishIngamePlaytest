monster("Liodile", {
	health = 8600, experience = 6310, speed = 165,
	outfit = { look = 1602 },
	corpse = 42214,


	bestiary = {
		number = 2338, class = "humanoid", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Ingol",
	},

	prefers = { nearest = 100 },

	says = { "Growl!", "Meat!" },

	loot = {
		{ "platinum coin", chance = 80.54, count = 23 },
		{ "small sapphire", chance = 9.79, count = 4 },
		{ "green crystal shard", chance = 5.36 },
		{ "liodile fang", chance = 4.03, count = 3 },
		{ "yellow gem", chance = 3.72 },
		{ "great spirit potion", chance = 2.68 },
		{ "assassin dagger", chance = 2.6 },
		{ "terra legs", chance = 2.42 },
		{ "springsprout rod", chance = 1.61 },
		{ "sacred tree amulet", chance = 0.83 },
		{ "leviathan's amulet", chance = 0.72 },
	},

	resists = { physical = -10, energy = 25, earth = 30, fire = -10, ice = -5, holy = -15, death = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
		{ element = "earth", damage = { 325, 400 }, chance = 50, range = 7, missile = "poison arrow" },
		{ element = "physical", damage = { 300, 400 }, chance = 34, range = 2, effect = "groundshaker" },
	},

	armor = 71, defense = 50, mitigation = 3.22,
})
