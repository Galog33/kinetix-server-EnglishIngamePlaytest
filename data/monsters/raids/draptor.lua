monster("Draptor", {
	health = 3000, experience = 2400, speed = 340,
	outfit = { look = 382 },
	corpse = 12329,
	prey = false,

	bestiary = {
		number = 695, class = "reptile", kills = { 2, 3, 5 }, points = 50, stars = 3, occurrence = "very rare",
		places = "Zao, north east of Dragonblaze Peaks during raid. There are up to 10 draptors per raid, while 6 of them may also appear in mission 8 of Wrath of the Emperor Quest.",
	},

	retarget = { every = 5, chance = 8 },
	flees_below = 350,
	avoids = { "poison" },

	shouts = { "EEHEEHEEHEEH", "SCREEEEECH", "GRRR" },

	loot = {
		{ "gold coin", chance = 33.75, count = 90 },
		{ "gold coin", chance = 33.75, count = 60 },
		{ "strong health potion", chance = 3.15 },
		{ "strong mana potion", chance = 4.15 },
		{ "dragon robe", chance = 0.95 },
		{ "draptor scales", chance = 6.65 },
	},

	resists = { physical = -20, energy = 100, earth = -20, fire = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 150 } },
		{ element = "energy", damage = { 130, 310 }, every = 3, chance = 30, radius = 3, effect = "yellow energy" },
		{ element = "energy", damage = { 200, 300 }, every = 3, chance = 35, range = 7, missile = "energy" },
		{ element = "fire", damage = { 70, 250 }, every = 2.5, chance = 17, length = 8, spread = 3, effect = "fire area" },
	},

	armor = 40, defense = 37, mitigation = 0.91,
	defenses = {
		{ heals = { 57, 93 }, every = 1, chance = 25, effect = "blue magic" },
		{ hastens = { by = 0.457, lasts = 5 }, chance = 12, effect = "red magic" },
	},
})
