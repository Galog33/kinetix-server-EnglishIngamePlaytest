monster("Wailing Widow", {
	health = 850, experience = 450, speed = 127,
	outfit = { look = 347 },
	race = "venom",
	corpse = 10393,

	bestiary = {
		number = 632, class = "vermin", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Zao Wailing Widow Cave, Northern Zao Plantations, Northern Brimstone Bug Cave, Razzachai, Chyllfroest, Krailos Spider Lair.",
	},

	prefers = { nearest = 70, most_harmful = 30 },
	avoids = { "fire", "energy" },

	says = { "Wizzzzzz!" },

	loot = {
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 37 },
		{ "halberd", chance = 4.46 },
		{ "plate shield", chance = 2.854 },
		{ "green mushroom", chance = 3.208 },
		{ "health potion", chance = 4.761 },
		{ "mana potion", chance = 4.785 },
		{ "zaoan halberd", chance = 2.21 },
		{ "widow's mandibles", chance = 20.95 },
		{ "wailing widow's necklace", chance = 0.9 },
	},

	resists = { earth = 100, fire = -10, holy = 10, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 120 }, over_time = { condition = "poison", total = 160, every = 4 } },
		{ drunk = 4, chance = 20, range = 7, radius = 4, effect = "red sound" },
		{ element = "life drain", damage = { 40, 70 }, chance = 10, radius = 3, effect = "red magic" },
		{ element = "earth", damage = { 60, 110 }, chance = 15, range = 7, missile = "poison" },
	},

	armor = 31,
	mitigation = 1.35,
	defenses = {
		{ heals = { 70, 100 }, chance = 5, effect = "white sound" },
		{ hastens = { by = 0.82, lasts = 5 }, chance = 15, effect = "yellow sound" },
	},
})
