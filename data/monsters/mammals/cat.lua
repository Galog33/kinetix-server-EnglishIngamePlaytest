monster("Cat", {
	health = 20, experience = 0, speed = 62,
	outfit = { look = 276 },
	corpse = 286,
	mana = 220, summonable = true, convinceable = true, illusionable = true, pushable = true, hostile = false, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 387, class = "mammal", kills = { 5, 10, 25 }, points = 1, stars = 0,
		places = "Carlin, Rookgaard, Factory Quarter, Yalahar, The Witches' Cliff (only accessible during a quest), probably more areas.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 8, steady = 95,
	avoids = { "fire", "energy", "poison" },

	says = { "Mew!", "Meow!", "Meow meow!" },

	attacks = {
		{ "melee", damage = 0 },
	},

	armor = 1, defense = 5, mitigation = 0.05,
})
