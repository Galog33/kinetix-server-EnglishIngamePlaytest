monster("Scarab", {
	health = 320, experience = 120, speed = 80,
	outfit = { look = 83 },
	race = "venom",
	corpse = 6024,
	pushable = true, mana = 395, summonable = true, illusionable = true,

	bestiary = {
		number = 83, class = "vermin", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Ankrahmun Tombs, the sand around Ankrahmun (use a shovel), deep in Larva caves, the path leading to Chor, beneath Fenrock, Lion's Rock.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 80,
	avoids = { "fire", "energy" },

	loot = {
		{ "gold coin", chance = 86.8, count = 52 },
		{ "small emerald", chance = 0.413 },
		{ "small amethyst", chance = 0.54 },
		{ "scarab coin", chance = 1.098 },
		{ "daramian mace", chance = 0.245 },
		{ "meat", chance = 40, count = 2 },
		{ "piece of scarab shell", chance = 4.95 },
	},

	resists = { physical = 5, energy = 10, earth = 100, fire = -18, ice = 20 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 0, 75 } },
		{ element = "earth", damage = { 0, 35 }, chance = 10, range = 1, missile = "poison" },
		{ leaves = "poison field", chance = 10, radius = 1 },
	},

	armor = 21, defense = 15, mitigation = 1.05,
	defenses = {
		{ hastens = { by = 0.2, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
