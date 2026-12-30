monster("Sibang", {
	health = 225, experience = 105, speed = 107,
	outfit = { look = 118 },
	corpse = 6045,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 118, class = "mammal", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "In Banuta, north-east of Port Hope.",
	},

	prefers = { nearest = 100 },
	distance = 4, steady = 70,
	avoids = { "fire", "energy", "poison" },

	says = { "Eeeeek! Eeeeek!", "Huh! Huh! Huh!", "Ahhuuaaa!" },

	loot = {
		{ "gold coin", chance = 88.8, count = 35 },
		{ "small stone", chance = 30.06, count = 3 },
		{ "banana", chance = 30, count = 12 },
		{ "orange", chance = 19.84, count = 5 },
		{ "banana sash", chance = 5 },
		{ "coconut", chance = 1.96, count = 3 },
		{ "melon", chance = 1 },
		{ "ape fur", chance = 1 },
	},

	resists = { fire = 25, ice = -15, holy = 10, death = -5 },
	immune = { "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 40 } },
		{ element = "physical", damage = { 0, 55 }, chance = 35, range = 7, missile = "small stone" },
	},

	armor = 15, defense = 15, mitigation = 1.31,
	defenses = {
		{ hastens = { by = 0.38, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
