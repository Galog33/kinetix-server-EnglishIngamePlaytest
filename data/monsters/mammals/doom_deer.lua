monster("Doom Deer", {
	health = 405, experience = 200, speed = 91,
	outfit = { look = 31 },
	corpse = 5970,
	prey = false,

	bestiary = {
		number = 559, class = "mammal", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "Isle of Evil.",
	},

	retarget = { every = 2, chance = 20 },
	prefers = { nearest = 100 },
	flees_below = 25,
	avoids = { "fire", "poison" },

	says = { "I bet it was you who killed my mom!" },

	loot = {
		{ "gold coin", chance = 50, count = 100 },
	},

	resists = { energy = 100, ["life drain"] = 100, drown = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ element = "energy", damage = { 35, 55 }, every = 4, chance = 30, length = 5, effect = "big clouds" },
	},

	armor = 19, defense = 35, mitigation = 0.7,
	defenses = {
		{ hastens = { by = 0.4, lasts = 8 }, every = 3, chance = 30, effect = "red magic" },
	},
})
