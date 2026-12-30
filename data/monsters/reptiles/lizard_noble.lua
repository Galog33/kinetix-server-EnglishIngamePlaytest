monster("Lizard Noble", {
	health = 7000, experience = 2000, speed = 128,
	outfit = { look = 115 },
	corpse = 6041,
	pushes_creatures = false, prey = false,

	bestiary = {
		number = 656, class = "reptile", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Razzachai.",
	},

	prefers = { nearest = 100 },
	distance = 4, flees_below = 80,
	avoids = { "energy" },

	says = { "Where are zhe guardz when you need zhem!" },

	loot = {
		{ "gold coin", chance = 91.3, count = 100 },
		{ "platinum coin", chance = 14.3, count = 20 },
		{ "strong health potion", chance = 10.1 },
		{ "small ruby", chance = 7.1, count = 5 },
		{ "great health potion", chance = 2.9 },
		{ "lizard scale", chance = 0.65 },
		{ "lizard leather", chance = 0.22 },
	},

	resists = { earth = 100, fire = 85 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 30 } },
		{ element = "earth", damage = { 120, 250 }, chance = 25, range = 7, effect = "poison area", missile = "poison" },
		{ element = "mana drain", damage = { 0, 100 }, chance = 10, range = 7, effect = "blue magic" },
	},

	armor = 27, defense = 15, mitigation = 1.61,
	defenses = {
		{ heals = { 200, 250 }, chance = 50, effect = "blue magic" },
	},
})
