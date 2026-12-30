monster("Worker Golem", {
	health = 1470, experience = 1250, speed = 80,
	outfit = { look = 304 },
	race = "venom",
	corpse = 8887,
	light = { level = 3, color = 35 },

	bestiary = {
		number = 503, class = "construct", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Factory Quarter.",
	},

	steady = 70,
	avoids = { "fire", "energy" },

	says = { "klonk klonk klonk", "Rrrtttarrrttarrrtta", "Awaiting orders.", "Secret objective complete." },
	shouts = { "INTRUDER ALARM!" },

	loot = {
		{ "gold coin", chance = 50, count = 40 },
		{ "gold coin", chance = 43, count = 100 },
		{ "nail", chance = 5, count = 5 },
		{ "gear crystal", chance = 2.27 },
		{ "great health potion", chance = 2.1 },
		{ 8895, chance = 1.54 }, -- rusted armor
		{ "great mana potion", chance = 1.47 },
		{ "gear wheel", chance = 1.007 },
		{ "spiked squelcher", chance = 1.003 },
		{ "iron ore", chance = 1.001 },
		{ "small diamond", chance = 1, count = 2 },
		{ "war hammer", chance = 0.92 },
		{ "life crystal", chance = 0.89 },
		{ 8898, chance = 0.89 }, -- rusted legs
		{ "great spirit potion", chance = 0.83 },
		{ "berserk potion", chance = 0.82 },
		{ "might ring", chance = 0.37 },
		{ 9066, chance = 0.156 }, -- crystal pedestal
		{ "bonebreaker", chance = 0.13 },
	},

	resists = { physical = 10, energy = -5, earth = 50, ice = 10, holy = 50, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 240 } },
		{ element = "physical", damage = { 0, 125 }, chance = 15, range = 7, missile = "small stone" },
	},

	armor = 35, defense = 35, mitigation = 2.09,
	defenses = {
		{ heals = { 200, 250 }, chance = 10, effect = "blue magic" },
	},
})
