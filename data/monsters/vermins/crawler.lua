monster("Crawler", {
	health = 1450, experience = 1000, speed = 125,
	outfit = { look = 456 },
	race = "venom",
	corpse = 13865,
	illusionable = true,

	bestiary = {
		number = 786, class = "vermin", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Hive, Hive Outpost.",
	},

	prefers = { nearest = 70, most_harmful = 30 },
	flees_below = 40, steady = 95,
	avoids = { "fire", "energy" },

	says = { "Chrssschrsss!", "Sssschrchrsss!" },

	loot = {
		{ "platinum coin", chance = 50.3 },
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 90 },
		{ "crawler head plating", chance = 18.43 },
		{ "compound eye", chance = 14.64 },
		{ "small topaz", chance = 10.04, count = 2 },
		{ "great mana potion", chance = 9.3 },
		{ "great health potion", chance = 6.2 },
		{ "war hammer", chance = 2.07 },
		{ "springsprout rod", chance = 0.71 },
		{ "yellow gem", chance = 0.53 },
		{ "grasshopper legs", chance = 0.1 },
	},

	resists = { earth = 100, fire = -8, ice = -7, holy = -5, death = 5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 228 }, over_time = { condition = "poison", total = 80, every = 4 } },
		{ element = "earth", damage = { 100, 180 }, chance = 20, range = 7, missile = "small earth" },
	},

	armor = 38, defense = 30, mitigation = 2,
	defenses = {
		{ hastens = { by = 0.3, lasts = 3 }, chance = 15, effect = "red magic" },
	},
})
