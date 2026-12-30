monster("Swarmer", {
	health = 460, experience = 350, speed = 128,
	outfit = { look = 460 },
	race = "venom",
	corpse = 13973,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 790, class = "vermin", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "The Hive, Hive Outpost.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 50, steady = 95,
	avoids = { "fire", "energy" },

	says = { "Flzlzlzlzlzlzlz!", "Rzlrzlrzlrzlrzlrzl!" },

	loot = {
		{ "gold coin", count = 75 },
		{ "small emerald", chance = 0.92 },
		{ "epee", chance = 0.45 },
		{ "swarmer antenna", chance = 15.3 },
		{ "compound eye", chance = 12.5 },
	},

	resists = { energy = 75, earth = 100, fire = -8, ice = -3 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 102 }, over_time = { condition = "poison", total = 80, every = 4 } },
		{ element = "life drain", damage = { 50, 110 }, chance = 20, range = 7, effect = "red magic" },
	},

	armor = 29, defense = 10, mitigation = 1.44,
	defenses = {
		{ hastens = { by = 0.22, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
