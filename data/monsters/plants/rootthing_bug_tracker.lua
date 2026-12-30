monster("Rootthing Bug Tracker", {
	health = 12500, experience = 10420, speed = 195,
	outfit = { look = 1763 },
	race = "venom",
	corpse = 48406,
	pushes_creatures = false,

	bestiary = {
		number = 2538, class = "plant", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Podzilla Stalk",
	},

	distance = 4,

	says = { "Ktsktskts!" },
	shouts = { "BRRRRN!!!", "FRRRRR!!!" },

	loot = {
		{ "platinum coin", chance = 74.62, count = 44 },
		{ "small emerald", chance = 6.18 },
		{ "resin parasite", chance = 4.84 },
		{ "demon root", chance = 4.51 },
		{ "springsprout rod", chance = 3.17 },
		{ "wood cape", chance = 1.17 },
		{ "green gem", chance = 1.17 },
		{ "golden legs", chance = 0.17 },
		{ "composite hornbow", chance = 0.17 },
		{ "Preserved Pink Seed", chance = 0.11 },
		{ "Preserved Red Seed", chance = 0.11 },
		{ "Preserved Yellow Seed", chance = 0.11 },
	},

	resists = { physical = 15, energy = 25, earth = 100, fire = -15, ice = -5, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ "rotthligholyulus", damage = { 630, 840 }, chance = 14 },
		{ element = "physical", damage = { 530, 720 }, chance = 20, radius = 4, effect = "explosion hit", aim = "target" },
		{ element = "earth", damage = { 460, 740 }, chance = 20, range = 6, radius = 2, effect = "poison area", missile = "poison", aim = "target" },
		{ "podzillaphyschain", chance = 16 },
		{ "rotthligexplo", damage = { 400, 625 }, chance = 18 },
	},

	armor = 92, defense = 92, mitigation = 4.01,
})
