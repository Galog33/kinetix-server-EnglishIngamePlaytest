monster("Sacred Spider", {
	health = 550, experience = 330, speed = 122,
	outfit = { look = 219 },
	race = "venom",
	corpse = 6060,
	pushes_creatures = false, prey = false,

	bestiary = {
		number = 709, class = "vermin", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Horestis Tomb (third floor and lower).",
	},

	prefers = { nearest = 70, weakest = 20, random = 10 },
	avoids = { "fire", "energy" },

	loot = {
		{ "gold coin", chance = 89.79, count = 100 },
		{ "gold coin", chance = 89.79, count = 19 },
		{ "scarab coin", chance = 6.71, count = 4 },
		{ "plate armor", chance = 5.05 },
		{ "spider fangs", chance = 25.38 },
		{ "gold ingot", chance = 0.06 },
	},

	resists = { energy = 10, earth = 100, fire = -15, ice = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 160 }, over_time = { condition = "poison", total = 80, every = 4 } },
		{ element = "earth", damage = { 50, 80 }, chance = 20, range = 7, missile = "poison" },
	},

	armor = 27, mitigation = 1.43,
})
