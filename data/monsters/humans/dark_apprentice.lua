monster("Dark Apprentice", {
	health = 225, experience = 100, speed = 86,
	outfit = { look = 133, head = 78, body = 57, legs = 95, feet = 115, addons = 1 },
	corpse = 18082,

	bestiary = {
		number = 372, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Magician Tower, Dark Cathedral, Hero Cave, Magician Quarter.",
	},

	prefers = { nearest = 100 },
	distance = 4,
	avoids = { "fire", "energy", "poison" },

	says = {
		"Outch!",
		"I must dispose of my masters enemies!",
		"Oops, I did it again.",
		"From the spirits that I called Sir, deliver me!",
	},

	loot = {
		{ "gold coin", chance = 75.1, count = 45 },
		{ "blank rune", chance = 8.125, count = 3 },
		{ "mana potion", chance = 2.98 },
		{ "health potion", chance = 2.9 },
		{ "wand of dragonbreath", chance = 1.98 },
		{ "wand of decay", chance = 0.11 },
		{ "reins", chance = 0.01 },
	},

	resists = { death = -5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 60 } },
		{ element = "fire", damage = { 2, 26 }, chance = 10, range = 7, missile = "fire" },
		{ element = "energy", damage = { 10, 20 }, chance = 10, range = 7, missile = "energy" },
		{ element = "physical", damage = { 0, 24 }, chance = 10, range = 7, missile = "small stone" },
		{ becomes = { monster = "cyclops", lasts = 2 }, chance = 1, range = 3, missile = "explosion", aim = "target" },
		{ becomes = { item = 2324, lasts = 2 }, chance = 1, radius = 4, effect = "blue magic" },
	},

	armor = 16, defense = 15, mitigation = 0.48,
	defenses = {
		{ heals = { 30, 40 }, chance = 15, effect = "green magic" },
		{ becomes = { monster = "green frog", lasts = 3 }, chance = 5, aim = "target" },
	},
})
