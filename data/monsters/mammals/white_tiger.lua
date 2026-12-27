monster("White Tiger", {
	health = 75, experience = 40, speed = 110,
	outfit = { look = 1649 },
	corpse = 43771,
	mana = 420, summonable = true, convinceable = true, illusionable = true,

	bestiary = {
		number = 2391, class = "mammal", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Oskayaat",
	},

	retarget = false,
	prefers = { nearest = 70, most_harmful = 30 },
	steady = 70,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "meat", chance = 35.19, count = 4 },
		{ "striped fur", chance = 10.83 },
	},

	resists = { ice = -10, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 40 } },
	},

	armor = 5, defense = 15, mitigation = 0.38,
	defenses = {
		{ hastens = { by = 0.2, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
