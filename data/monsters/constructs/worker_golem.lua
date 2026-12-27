monster("Worker Golem", {
	health = 1470, experience = 1250, speed = 80,
	outfit = { look = 304 },
	race = "venom",
	corpse = 8887,
	light = { level = 3, color = 35 },
	prey = false,

	bestiary = {
		number = 503, class = "construct", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Factory Quarter.",
	},

	steady = 70,
	avoids = { "fire", "energy" },

	says = { "klonk klonk klonk", "Rrrtttarrrttarrrtta", "Awaiting orders.", "Secret objective complete." },
	shouts = { "INTRUDER ALARM!" },

	loot = {
		{ "small diamond", chance = 1, count = 2 },
		{ "gold coin", chance = 43, count = 100 },
		{ "gold coin", chance = 50, count = 40 },
		{ "might ring", chance = 0.37 },
		{ "life crystal", chance = 0.89 },
		{ "war hammer", chance = 0.92 },
		{ "iron ore", chance = 1.001 },
		{ "bonebreaker", chance = 0.13 },
		{ "berserk potion", chance = 0.82 },
		{ "spiked squelcher", chance = 1.003 },
		{ "great mana potion", chance = 1.47 },
		{ "great health potion", chance = 2.1 },
		{ "nail", chance = 5, count = 5 },
		{ "great spirit potion", chance = 0.83 },
		{ "gear wheel", chance = 1.007 },
		{ 8895, chance = 0.2 }, -- rusted armor
		{ 8898, chance = 0.05 }, -- rusted legs
		{ 9066, chance = 2.27 }, -- crystal pedestal
		{ "gear crystal", chance = 2.27 },
	},

	resists = { physical = 10, energy = -5, earth = 50, ice = 10, holy = 50, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 240 } },
		{ element = "physical", damage = { 0, 125 }, chance = 15, range = 7, missile = "small stone" },
	},

	armor = 35, defense = 35, mitigation = 1.32,
	defenses = {
		{ heals = { 200, 250 }, chance = 10, effect = "blue magic" },
	},
})
