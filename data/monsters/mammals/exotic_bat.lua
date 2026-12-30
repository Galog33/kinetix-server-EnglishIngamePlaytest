monster("Exotic Bat", {
	description = "a exotic bat",
	health = 1500, experience = 1200, speed = 100,
	outfit = { look = 1373 },
	race = "venom",
	corpse = 35690,
	mana = 250, pushes_creatures = false,

	bestiary = {
		number = 2051, class = "mammal", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Exotic cave Spider cave.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 10,
	avoids = { "fire" },

	says = { "Flap! Flap! Flap!" },

	loot = {
		{ "platinum coin", count = 4 },
		{ "great mana potion", chance = 30, count = 2 },
		{ "terra amulet", chance = 6 },
		{ "dark mushroom", chance = 15, count = 6 },
		{ "green mushroom", chance = 10.3, count = 5 },
		{ "garlic necklace", chance = 5 },
		{ "bat wing", chance = 5, count = 2 },
	},

	resists = { energy = 5, earth = 1, fire = -10, ice = 5, holy = 5, death = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 10, 130 } },
		{ element = "earth", damage = { 90, 170 }, chance = 15, length = 5, spread = 2, effect = "green rings" },
		{ element = "physical", damage = { 70, 170 }, chance = 10, range = 7, radius = 3, effect = "yellow rings", aim = "target" },
	},

	armor = 40, defense = 40, mitigation = 1.87,
})
