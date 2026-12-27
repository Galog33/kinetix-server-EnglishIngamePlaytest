monster("Slick Water Elemental", {
	health = 550, experience = 450, speed = 140,
	outfit = { look = 286 },
	race = "undead",
	corpse = 8137,
	illusionable = true, pushes_creatures = false,

	retarget = { every = 20, chance = 15 },
	flees_below = 1, steady = 85,
	avoids = { "energy" },

	shouts = { "BLUUUUB", "SPLISH SPLASH" },

	loot = {
		{ "gold coin", chance = 22.5, count = 70 },
		{ "gold coin", chance = 22.5, count = 60 },
		{ "shiver arrow", chance = 2.575, count = 3 },
		{ "iced soil", chance = 6 },
	},

	resists = { physical = 45, earth = 100, fire = 100, drown = 100, ice = 100, holy = 40, death = 1 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 175 } },
		{ element = "earth", damage = { 0, 130 }, chance = 20, range = 7, missile = "earth" },
		{ element = "ice", damage = { 0, 220 }, every = 1, chance = 10, range = 6, missile = "snowball" },
		{ element = "ice", damage = { 0, 103 }, chance = 18, range = 4, missile = "small ice" },
	},

	armor = 30, defense = 30,
	defenses = {
		{ heals = { 90, 150 }, chance = 15, effect = "blue magic" },
	},
})
