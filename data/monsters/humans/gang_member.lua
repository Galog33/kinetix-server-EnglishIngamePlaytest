monster("Gang Member", {
	health = 295, experience = 70, speed = 95,
	outfit = { look = 151, head = 114, body = 19, legs = 23, feet = 40 },
	corpse = 18122,
	mana = 450, convinceable = true, pushable = true, pushes_creatures = false,

	bestiary = {
		number = 526, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Throughout the Foreigner, Factory, and Trade Quarters in Yalahar.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 35,
	avoids = { "fire", "energy", "poison" },

	says = {
		"This is our territory!",
		"Help me guys!",
		"I don't like the way you look!",
		"You're wearing the wrong colours!",
		"Don't mess with us!",
	},

	loot = {
		{ "gold coin", chance = 50.11, count = 30 },
		{ "leather legs", chance = 15.33 },
		{ "mace", chance = 9.73 },
		{ "brown bread", chance = 5.44 },
		{ "studded legs", chance = 5.22 },
		{ 3093, chance = 0.74 }, -- club ring
	},

	resists = { death = -5 },

	attacks = {
		{ "melee", damage = { 0, 70 } },
	},

	armor = 8, defense = 15, mitigation = 0.6,
})
