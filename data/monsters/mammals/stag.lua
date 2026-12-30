monster("Stag", {
	health = 50, experience = 0, speed = 98,
	outfit = { look = 1913 },
	corpse = 52841,
	mana = 260, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false, hostile = false, prey = false,

	bestiary = {
		number = 2774, class = "mammal", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "Isle of Ada.",
	},

	flees_below = 50, avoids = { "fire", "energy", "poison" },

	loot = {
		{ "meat", chance = 79.18, count = 4 },
		{ 3582, chance = 47.24 }, -- ham
		{ "tender venison", chance = 24.8 },
		{ "antlers", chance = 2.35 },
	},

	armor = 2, defense = 5, mitigation = 0.08,
})
