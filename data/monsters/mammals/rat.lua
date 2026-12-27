monster("Rat", {
	health = 20, experience = 5, speed = 67,
	outfit = { look = 21 },
	corpse = 5964,
	mana = 200, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 21, class = "mammal", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "Rookgaard and Mainland, in most sewers and caves near towns. They can be found almost everywhere in Tibia.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 5,
	avoids = { "fire", "energy", "poison" },
	events = { "RationalRequestRatDeath" },

	says = { "Meep!" },

	loot = {
		{ "gold coin", count = 4 },
		{ 3607, chance = 39.41 }, -- cheese
	},

	resists = { earth = 20, ice = -10, holy = 20, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 8 } },
	},

	armor = 1, defense = 5, mitigation = 0.07,
})
