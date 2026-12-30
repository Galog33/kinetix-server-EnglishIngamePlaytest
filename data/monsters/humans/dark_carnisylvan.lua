monster("Dark Carnisylvan", {
	health = 7500, experience = 4400, speed = 120,
	outfit = { look = 1418, head = 76, body = 57, feet = 19, addons = 2 },
	race = "venom",
	corpse = 36892,

	bestiary = {
		number = 2109, class = "human", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Forest of Life.",
	},

	retarget = { every = 2, chance = 25 },
	avoids = { "fire" },

	says = { "Kiiillmeee!", "Tcheeech!", "Wwwhy...?" },

	loot = {
		{ "platinum coin", chance = 100, count = 19 },
		{ 3115, chance = 39.69 }, -- bone
		{ "carnisylvan finger", chance = 17.49 },
		{ "carnisylvan bark", chance = 11.49 },
		{ "great mana potion", chance = 9.66 },
		{ "underworld rod", chance = 4.44 },
		{ "wand of starstorm", chance = 3.66 },
		{ "hailstorm rod", chance = 3.66 },
		{ "spellbook of warding", chance = 3.39 },
		{ "springsprout rod", chance = 2.61 },
		{ 3059, chance = 2.35 }, -- spellbook
		{ "human teeth", chance = 1.04 },
		{ "gold ring", chance = 0.78 },
		{ "butterfly ring", chance = 0.52 },
	},

	resists = { earth = 10, fire = -20, ice = -10, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ element = "death", damage = { 200, 500 }, every = 2.7, chance = 40, range = 2, radius = 7, effect = "death area", missile = "sudden death", aim = "target" },
		{ element = "earth", damage = { 350, 450 }, chance = 70, range = 5, effect = "poison area", missile = "small earth" },
	},

	armor = 41, defense = 41, mitigation = 1.44,
	defenses = {
		{ heals = { 80, 210 }, chance = 15, effect = "blue magic" },
		{ hastens = { by = 0.33, lasts = 8 }, chance = 10, effect = "hit area" },
	},
})
