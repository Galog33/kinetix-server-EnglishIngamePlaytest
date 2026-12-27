monster("Eternal Guardian", {
	health = 2500, experience = 1800, speed = 102,
	outfit = { look = 345 },
	race = "undead",
	corpse = 10383,
	prey = false,

	bestiary = {
		number = 615, class = "construct", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "North-east Muggy Plains, Deeper Banuta.",
	},

	avoids = { "energy" },

	says = { "Zzrrkrrch!", "<crackle>" },

	loot = {
		{ "small stone", chance = 30.23, count = 10 },
		{ "gold coin", chance = 99.93, count = 100 },
		{ "platinum coin", chance = 99.54, count = 4 },
		{ "guardian halberd", chance = 0.56 },
		{ "tower shield", chance = 0.82 },
		{ "iron ore", chance = 1.7 },
		{ "ancient stone", chance = 20.02 },
		{ "shiny stone", chance = 0.8 },
		{ "zaoan sword", chance = 0.1 },
		{ "zaoan halberd", chance = 1.86 },
		{ "spiked iron ball", chance = 9.96 },
		{ "clay lump", chance = 0.72 },
		{ "piece of marble rock", chance = 0.43 },
		{ 12600, chance = 0.4 }, -- coal
	},

	resists = { physical = 20, energy = 10, earth = 100, fire = 70, drown = 100, ice = 10, holy = 20, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
	},

	armor = 62, defense = 40, mitigation = 1.18,
})
