monster("Diabolic Imp", {
	health = 1950, experience = 2900, speed = 105,
	outfit = { look = 237 },
	race = "fire",
	corpse = 6363,

	bestiary = {
		number = 288, class = "demon", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Inquisition, Pits of Inferno, Fenrock, Fury Dungeon and inside the Hellgore volcano on Goroma during the Fire from the Earth Mini World Change.",
	},

	distance = 4, flees_below = 400,
	avoids = { "energy" },

	says = { "Muahaha!", "He he he." },

	loot = {
		{ "gold coin", chance = 50, count = 100 },
		{ "pitchfork", chance = 50 },
		{ "gold coin", chance = 40, count = 97 },
		{ "flask of demonic blood", chance = 25, count = 2 },
		{ "blank rune", chance = 16.666, count = 2 },
		{ "cleaver", chance = 8.83 },
		{ "guardian shield", chance = 8.13 },
		{ "demonic essence", chance = 8 },
		{ "soul orb", chance = 7.23 },
		{ 3307, chance = 5.66 }, -- scimitar
		{ "gold coin", chance = 3.39, count = 7 },
		{ "platinum coin", chance = 3.38, count = 7 },
		{ 3049, chance = 2.702 }, -- stealth ring
		{ "small amethyst", chance = 2.25, count = 3 },
		{ "double axe", chance = 1.994 },
		{ "necrotic rod", chance = 0.83 },
		{ "magma monocle", chance = 0.43 },
		{ "magma coat", chance = 0.25 },
		{ 6299, chance = 0.12 }, -- death ring
	},

	resists = { earth = 50, fire = 100, ["life drain"] = 100, ice = -10, holy = -5, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 240 }, over_time = { condition = "poison", total = 160, every = 4 } },
		{ element = "fire", damage = { 100, 240 }, chance = 20, range = 7, radius = 4, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "fire", damage = { 300, 430 }, chance = 10, range = 7, radius = 2, effect = "fire attack", missile = "fire", aim = "target" },
		{ "diabolic imp skill reducer", chance = 5, range = 5 },
	},

	armor = 29, defense = 25, mitigation = 2.31,
	defenses = {
		{ heals = { 650, 800 }, chance = 10, effect = "blue magic" },
		{ hastens = { by = 0.8, lasts = 2 }, chance = 15, effect = "red magic" },
		{ invisible = 10, chance = 10, effect = "teleport" },
	},
})
