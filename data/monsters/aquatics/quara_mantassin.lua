monster("Quara Mantassin", {
	health = 800, experience = 600, speed = 295,
	outfit = { look = 72 },
	corpse = 6064,
	light = { level = 2, color = 35 },
	mana = 480, convinceable = true, pushes_creatures = false,

	bestiary = {
		number = 241, class = "aquatic", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Calassa, Frozen Trench, Yalahar (Sunken Quarter).",
	},

	prefers = { nearest = 100 },
	flees_below = 40, steady = 80,
	avoids = { "energy", "poison" },

	says = { "Shrrrr", "Zuerk Pachak!" },

	loot = {
		{ "gold coin", chance = 5, count = 100 },
		{ "gold coin", chance = 29, count = 29 },
		{ "mantassin tail", chance = 12.6 },
		{ "shrimp", chance = 5.17, count = 5 },
		{ "halberd", chance = 4.97 },
		{ "small sapphire", chance = 1.13 },
		{ "cape", chance = 1.09 },
		{ 3049, chance = 1.05 }, -- stealth ring
		{ "two handed sword", chance = 0.99 },
		{ "fish fin", chance = 0.61 },
		{ "strange helmet", chance = 0.1 },
		{ "blue robe", chance = 0.06 },
	},

	resists = { energy = -25, earth = -10, fire = 100, ["life drain"] = 100, drown = 100, ice = 100 },

	attacks = {
		{ "melee", damage = { 0, 138 }, effect = "blood" },
	},

	armor = 16, defense = 15, mitigation = 1.09,
	defenses = {
		{ invisible = 10, chance = 20, effect = "blue magic" },
		{ hastens = { by = 0.4, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
