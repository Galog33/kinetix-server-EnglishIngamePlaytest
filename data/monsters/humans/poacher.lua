monster("Poacher", {
	health = 90, experience = 70, speed = 99,
	outfit = { look = 129, head = 60, body = 118, legs = 118, feet = 116, addons = 1 },
	corpse = 18206,
	mana = 530, convinceable = true, illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 376, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "South of Elvenbane and Ab'Dendriel, Ferngrims Gate, Northeast of Carlin, Edron Hunter Camps, Yalahar - Trade Quarter and Foreigner Quarter.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 10,
	avoids = { "fire", "energy", "poison" },

	says = { "You will not live to tell anyone!", "You are my game today!", "Look what has stepped into my trap!" },

	loot = {
		{ 2920, chance = 4.18 }, -- torch
		{ "bow", chance = 14.93 },
		{ "leather helmet", chance = 30.6 },
		{ "arrow", chance = 49.5, count = 17 },
		{ "poison arrow", chance = 2.93, count = 3 },
		{ 3481, chance = 0.71 }, -- closed trap
		{ "leather legs", chance = 26.74 },
		{ "roll", chance = 11.11, count = 2 },
	},

	attacks = {
		{ "melee", damage = { 0, 35 } },
		{ element = "physical", damage = { 0, 35 }, chance = 15, range = 7, missile = "arrow" },
	},

	armor = 10, defense = 15, mitigation = 0.52,
})
