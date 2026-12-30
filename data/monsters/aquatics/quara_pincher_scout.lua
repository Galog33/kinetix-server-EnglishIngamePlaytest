monster("Quara Pincher Scout", {
	health = 775, experience = 600, speed = 78,
	outfit = { look = 77 },
	corpse = 6063,
	light = { level = 2, color = 35 },
	pushes_creatures = false,

	bestiary = {
		number = 246, class = "aquatic", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Malada, Hrodmir Quara Scout Caves, Quara Grotto, Oramond.",
	},

	prefers = { nearest = 100 },
	avoids = { "energy", "poison" },

	says = { "Clank! Clank!", "Clap!", "Crrrk! Crrrk!" },

	loot = {
		{ "gold coin", chance = 49, count = 100 },
		{ "gold coin", chance = 40, count = 29 },
		{ "quara pincers", chance = 9.94 },
		{ "plate armor", chance = 4.17 },
		{ "small ruby", chance = 3.44, count = 2 },
		{ "halberd", chance = 2.07 },
		{ "fish fin", chance = 0.8 },
		{ "life crystal", chance = 0.79 },
	},

	resists = { energy = -10, earth = -10, fire = 100, ["life drain"] = 100, drown = 100, ice = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 240 }, effect = "blood" },
		{ slows = { by = 0.6, lasts = 3 }, chance = 20, range = 1, effect = "red magic" },
	},

	armor = 70, defense = 45, mitigation = 1.44,
})
