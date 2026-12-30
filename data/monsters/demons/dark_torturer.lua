monster("Dark Torturer", {
	health = 7350, experience = 4650, speed = 185,
	outfit = { look = 234 },
	race = "undead",
	corpse = 6327,

	bestiary = {
		number = 285, class = "demon", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Pits of Inferno, Vengoth, The Inquisition Quest's Blood Halls, Oramond Dungeon, Oramond Fury Dungeon, Roshamuul Prison, Grounds of Damnation and Halls of Ascension.",
	},

	flees_below = 500,
	steady = 80,
	avoids = { "energy" },

	says = { "You like it, don't you?", "IahaEhheAie!", "It's party time!", "Harrr, Harrr!", "The torturer is in!" },

	loot = {
		{ "ham", chance = 65.3, count = 2 },
		{ "platinum coin", chance = 47.85, count = 8 },
		{ "gold coin", chance = 43.5, count = 100 },
		{ "gold coin", chance = 34.8, count = 99 },
		{ "flask of demonic blood", chance = 29, count = 3 },
		{ "soul orb", chance = 20.01 },
		{ "great mana potion", chance = 12.902, count = 2 },
		{ "demonic essence", chance = 9.34 },
		{ "great health potion", chance = 8.7, count = 2 },
		{ 3461, chance = 4.568 }, -- saw
		{ "steel boots", chance = 4.394 },
		{ "gold ingot", chance = 2.732 },
		{ "orichalcum pearl", chance = 2.401, count = 2 },
		{ "cat's paw", chance = 1.933 },
		{ "assassin star", chance = 1.933, count = 5 },
		{ 6299, chance = 1.747 }, -- death ring
		{ "jewelled backpack", chance = 1.037 },
		{ "butcher's axe", chance = 0.74 },
		{ "vile axe", chance = 0.418 },
		{ "golden legs", chance = 0.026 },
	},

	resists = { energy = 30, earth = 90, fire = 100, ice = -10, holy = -10, death = 10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
		{ element = "physical", damage = { 0, 781 }, chance = 10, range = 7, missile = "throwing knife" },
		{ "dark torturer skill reducer", chance = 5 },
	},

	armor = 45, defense = 40, mitigation = 2.76,
	defenses = {
		{ heals = { 200, 250 }, chance = 10, effect = "blue magic" },
	},
})
