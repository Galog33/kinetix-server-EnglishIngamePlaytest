monster("Insect Swarm", {
	health = 50, experience = 40, speed = 118,
	outfit = { look = 349 },
	race = "undead",
	corpse = 10403,
	pushes_items = false, pushable = true, pushes_creatures = false, prey = false,

	bestiary = {
		number = 621, class = "vermin", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Zao Steppe, Northern Zao Plantations and the Horestis Tomb (only when the curse of Horestis is not active).",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "Srrrrr" },

	resists = { earth = 100, fire = -10 },

	attacks = {
		{ "melee", damage = { 0, 10 }, over_time = { condition = "poison", total = 16, every = 4 } },
		{ element = "life drain", damage = { 0, 15 }, chance = 15, range = 1, effect = "red magic" },
	},

	armor = 4, defense = 5, mitigation = 0.68,
})
