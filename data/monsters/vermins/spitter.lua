monster("Spitter", {
	health = 1500, experience = 1100, speed = 135,
	outfit = { look = 461 },
	race = "venom",
	corpse = 13979,
	illusionable = true,

	bestiary = {
		number = 791, class = "vermin", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "The Hive, Hive Outpost.",
	},

	prefers = { nearest = 100 },
	flees_below = 40, steady = 95,
	avoids = { "fire", "energy" },

	says = { "Spotz!" },

	loot = {
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 90 },
		{ "small amethyst", chance = 8, count = 2 },
		{ "platinum coin", chance = 75.25 },
		{ "green gem", chance = 0.21 },
		{ 3053, chance = 2.4 }, -- time ring
		{ "platinum amulet", chance = 0.26 },
		{ "crusader helmet", chance = 0.23 },
		{ "brown mushroom", chance = 7.5, count = 3 },
		{ "mastermind potion", chance = 0.31 },
		{ "crystal sword", chance = 2 },
		{ "great mana potion", chance = 8 },
		{ "great health potion", chance = 5 },
		{ "spitter nose", chance = 18 },
		{ "compound eye", chance = 15 },
		{ "calopteryx cape", chance = 0.24 },
		{ "grasshopper legs", chance = 0.13 },
	},

	resists = { energy = -11, earth = 100, fire = 5, ice = -5, death = 15 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 150 }, over_time = { condition = "poison", total = 240, every = 4 } },
		{ element = "earth", damage = { 100, 160 }, chance = 20, range = 7, radius = 3, effect = "poison area", missile = "poison", aim = "target" },
		{ slows = { by = 0.6, lasts = 15 }, chance = 15, range = 7, missile = "poison" },
	},

	armor = 48, defense = 20, mitigation = 2.54,
	defenses = {
		{ hastens = { by = 0.4, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
