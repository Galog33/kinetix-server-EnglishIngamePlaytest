monster("White Tiger", {
	health = 75, experience = 40, speed = 110,
	outfit = { look = 1649 },
	corpse = 43771,
	illusionable = true,

	bestiary = {
		number = 2391, class = "mammal", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Oskayaat",
	},

	retarget = false,
	prefers = { nearest = 70, most_harmful = 30 },
	steady = 70,
	avoids = { "fire", "energy", "poison" },

	says = { "Roarrr!", "Growl!", "Grrr!" },

	loot = {
		{ "meat", chance = 35.19, count = 3 },
		{ "striped fur", chance = 10.83, count = 3 },
	},

	resists = { ice = -10, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 40 } },
	},

	armor = 12, defense = 15, mitigation = 0.89,
	defenses = {
		{ hastens = { by = 0.2, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
