monster("Ladybug", {
	health = 255, experience = 70, speed = 52,
	outfit = { look = 448 },
	race = "venom",
	corpse = 13845,
	illusionable = true, prey = false,

	bestiary = {
		number = 778, class = "vermin", kills = { 25, 250, 500 }, points = 15, stars = 2, occurrence = "rare",
		places = "The Hive surface during the Hive Born World Change's third stage.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 60, steady = 95,

	says = { "Nee Pah!" },

	loot = {
		{ "gold coin", chance = 65, count = 40 },
	},

	resists = { physical = -10, earth = 50, fire = -15, ice = -5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 4 } },
		{ element = "earth", damage = { 0, 20 }, chance = 15, range = 1, missile = "poison" },
		{ element = "earth", damage = { 0, 20 }, chance = 15, range = 7, missile = "poison" },
	},

	armor = 8, defense = 10, mitigation = 0.64,
})
