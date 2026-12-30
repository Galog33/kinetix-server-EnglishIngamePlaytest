monster("Imperial", {
	health = 100, experience = 0, speed = 98,
	outfit = { look = 1914 },
	corpse = 52845,
	mana = 260, summonable = true, convinceable = true, illusionable = true, pushes_creatures = false, hostile = false, prey = false,

	bestiary = {
		number = 2775, class = "mammal", kills = { 2, 3, 5 }, points = 10, stars = 1, occurrence = "very rare",
		places = "Arean Outskirts.",
	},

	flees_below = 100, avoids = { "fire", "energy", "poison" },

	loot = {
		{ "tender venison" },
		{ "meat", chance = 86.27, count = 4 },
		{ 3582, chance = 41.18 }, -- ham
		{ "antlers", chance = 5.88 },
	},

	armor = 2, defense = 5, mitigation = 0.08,
})
