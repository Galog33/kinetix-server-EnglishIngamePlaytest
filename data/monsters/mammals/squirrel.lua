monster("Squirrel", {
	health = 20, experience = 0, speed = 240,
	outfit = { look = 274 },
	corpse = 276,
	mana = 220, summonable = true, convinceable = true, illusionable = true, pushable = true, hostile = false, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 384, class = "mammal", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "North of Carlin, Northwest of Thais, East of Kazordoon, Yalahar, Dawnport, Edron Hunters Camp, Plains of Havoc and other Tibian woods.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 20, steady = 95,
	avoids = { "fire", "energy", "poison" },

	says = { "Chchch" },

	loot = {
		{ "walnut", chance = 1.14 },
		{ "peanut", chance = 0.98 },
		{ "acorn", chance = 50.41 },
	},

	armor = 1, defense = 5, mitigation = 0.05,
})
