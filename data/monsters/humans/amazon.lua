monster("Amazon", {
	health = 110, experience = 60, speed = 86,
	outfit = { look = 137, head = 113, body = 120, legs = 95, feet = 115 },
	corpse = 18042,
	mana = 390, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_creatures = false,

	bestiary = {
		number = 77, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Venore Amazon Camp, Carlin Amazon Camp, Amazon Tower, east of Carlin, underneath the Fields of Glory, west of Venore, Oasis Tomb, on the smallest of the Laguna Islands, Foreigner Quarter and Trade Quarter.",
	},

	prefers = { nearest = 100 },
	distance = 4,
	avoids = { "fire", "energy", "poison" },

	says = { "Your head shall be mine!", "Your head will be mine!", "Yeeee ha!" },

	loot = {
		{ "dagger", chance = 80 },
		{ 3114, chance = 80, count = 2 }, -- skull
		{ "gold coin", chance = 40, count = 36 },
		{ "brown bread", chance = 30, count = 2 },
		{ "sabre", chance = 23 },
		{ "girlish hair decoration", chance = 10 },
		{ "protective charm", chance = 5.2 },
		{ 2920, chance = 1 }, -- torch
		{ "crystal necklace", chance = 0.26 },
		{ "small ruby", chance = 0.13 },
	},

	resists = { physical = -5, death = -5 },

	attacks = {
		{ "melee", damage = { 0, 45 } },
		{ element = "physical", damage = { 0, 40 }, chance = 15, range = 5, missile = "throwing knife" },
	},

	armor = 11, defense = 10, mitigation = 0.44,
})
