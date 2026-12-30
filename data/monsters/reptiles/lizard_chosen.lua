monster("Lizard Chosen", {
	health = 3050, experience = 2530, speed = 136,
	outfit = { look = 344 },
	corpse = 10371,
	pushes_creatures = false,

	bestiary = {
		number = 620, class = "reptile", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Temple of Equilibrium (Zao) Hidden stairs, Fire Dragon Dojo, Corruption Hole, Razzachai.",
	},

	prefers = { nearest = 100 },
	flees_below = 50, steady = 80,
	avoids = { "fire", "energy" },

	says = { "Grzzzzzzz!", "Kzzzzzzz!", "Garrrblarrrrzzzz!" },

	loot = {
		{ "gold coin", chance = 33, count = 100 },
		{ "gold coin", chance = 32, count = 100 },
		{ "gold coin", chance = 32, count = 36 },
		{ "spiked iron ball", chance = 9.89 },
		{ "great health potion", chance = 6.82, count = 3 },
		{ "cursed shoulder spikes", chance = 5.8 },
		{ "corrupted flag", chance = 3.35 },
		{ "platinum coin", chance = 2.92, count = 5 },
		{ "scale of corruption", chance = 2.87 },
		{ "small diamond", chance = 2.55, count = 5 },
		{ "lizard leather", chance = 2 },
		{ "tower shield", chance = 1.1 },
		{ "lizard scale", chance = 0.98, count = 3 },
		{ "zaoan armor", chance = 0.98 },
		{ "zaoan legs", chance = 0.94 },
		{ "zaoan shoes", chance = 0.81 },
		{ 50152, chance = 0.557 }, -- collar of orange plasma
		{ "zaoan helmet", chance = 0.14 },
	},

	resists = { energy = 20, earth = 100, fire = 10, ice = 10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 360 } },
		-- poison
		{ over_time = { condition = "poison", total = { 240, 320 }, every = 2 }, chance = 15, length = 3, spread = 2, effect = "poison area" },
		{ element = "earth", damage = { 190, 340 }, chance = 15, radius = 3, effect = "poison hit" },
		{ element = "earth", damage = { 90, 180 }, chance = 10, length = 8, spread = 3, effect = "green rings" },
	},

	armor = 28, defense = 45, mitigation = 1.48,
	defenses = {
		{ heals = { 75, 125 }, chance = 10, effect = "green magic" },
	},
})
