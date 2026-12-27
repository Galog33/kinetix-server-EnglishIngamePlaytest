monster("Blood Crab", {
	health = 290, experience = 160, speed = 80,
	outfit = { look = 200 },
	corpse = 6075,
	mana = 505, summonable = true, convinceable = true, illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 261, class = "aquatic", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Goroma (beyond electric barrier), Laguna Islands, Shattered Isles, Underground Port Hope, Mistrock, Treasure Island. There is also one underwater next to The Tibianic, however it is unreachable.",
	},

	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	loot = {
		{ "gold coin", chance = 85.75, count = 20 },
		{ 3578, chance = 14.3 }, -- fish
		{ "bloody pincers", chance = 6.19 },
		{ "chain armor", chance = 5.24 },
		{ "brass legs", chance = 2.12 },
		{ "white pearl", chance = 0.53 },
	},

	resists = { physical = 5, energy = -5, earth = 100, fire = -10, drown = 100, ice = 100 },

	attacks = {
		{ "melee", damage = { 0, 110 }, effect = "blood" },
	},

	armor = 28, defense = 28, mitigation = 0.46,
})
