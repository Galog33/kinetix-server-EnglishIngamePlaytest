monster("Killer Rabbit", {
	health = 205, experience = 160, speed = 170,
	outfit = { look = 74 },
	corpse = 6017,
	pushes_items = false, pushable = true, prey = false,

	bestiary = {
		number = 560, class = "mammal", kills = { 25, 250, 500 }, points = 15, stars = 2, occurrence = "uncommon",
		places = "Isle of Evil.",
	},

	retarget = { every = 5, chance = 20 },
	flees_below = 15,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "Who is lunch NOW?" },

	loot = {
		{ "gold coin", chance = 38.5, count = 90 },
	},

	attacks = {
		{ "melee", damage = { 0, 100 }, every = 1.2 },
		{ element = "physical", damage = { 0, 50 }, chance = 30, range = 1 },
	},

	armor = 17, defense = 35, mitigation = 0.8,
	defenses = {
		{ hastens = { by = 0.38, lasts = 8 }, every = 1, chance = 40, effect = "energy hit" },
		{ invisible = 10, chance = 30, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "killer rabbit", chance = 30 },
	},
})
