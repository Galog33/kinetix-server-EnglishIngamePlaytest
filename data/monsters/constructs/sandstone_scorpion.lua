monster("Sandstone Scorpion", {
	health = 900, experience = 680, speed = 110,
	outfit = { look = 398 },
	race = "undead",
	corpse = 12512,
	prey = false,

	bestiary = {
		number = 705, class = "construct", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Horestis Tomb.",
	},

	prefers = { nearest = 60, random = 40 },
	avoids = { "energy" },

	says = { "*rattle*", "*tak tak*", "*tak tak tak*" },

	loot = {
		{ "gold coin", chance = 92.59, count = 128 },
		{ "platinum coin", chance = 10.75, count = 2 },
		{ "small emerald", chance = 10.1, count = 2 },
		{ "daramian mace", chance = 5.1 },
		{ "steel helmet", chance = 4.62 },
		{ "black shield", chance = 1.82 },
		{ "fist on a stick", chance = 0.22 },
	},

	resists = { energy = -10, earth = 90, fire = 40, ice = -10, holy = -10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 193 }, over_time = { condition = "poison", total = 1000, every = 4 } },
	},

	armor = 42, mitigation = 1.78,
	defenses = {
		{ heals = { 60, 100 }, chance = 10, effect = "blue magic" },
	},
})
