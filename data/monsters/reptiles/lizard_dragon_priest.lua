monster("Lizard Dragon Priest", {
	health = 1450, experience = 1320, speed = 128,
	outfit = { look = 339 },
	corpse = 10363,
	pushes_creatures = false,

	bestiary = {
		number = 623, class = "reptile", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Zzaion, Zao Palace and its antechambers, Muggy Plains, Corruption Hole, Razachai, Temple of Equilibrium, Northern Zao Plantations.",
	},

	prefers = { nearest = 100 },
	distance = 4, flees_below = 50,
	avoids = { "energy" },

	says = { "I ssssmell warm blood!" },

	loot = {
		{ "gold coin", chance = 5, count = 100 },
		{ "gold coin", chance = 4.4, count = 88 },
		{ "small amethyst", chance = 4.9, count = 3 },
		{ "platinum coin", chance = 4.09, count = 2 },
		{ "yellow gem", chance = 1 },
		{ 3052, chance = 0.77 }, -- life ring
		{ "terra rod", chance = 1.001 },
		{ "wand of inferno", chance = 1.48 },
		{ "lizard leather", chance = 0.98 },
		{ "lizard scale", chance = 1.13 },
		{ "strong mana potion", chance = 12.11 },
		{ "great mana potion", chance = 7.94 },
		{ "focus cape", chance = 0.66 },
		{ "bunch of ripe rice", chance = 0.96 },
		{ "zaoan shoes", chance = 0.45 },
		{ "zaoan robe", chance = 0.3 },
		{ "dragon priest's wandtip", chance = 9.91 },
	},

	resists = { earth = 100, fire = 85 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 50 } },
		{ element = "fire", damage = { 125, 190 }, chance = 20, range = 7, effect = "fire attack", missile = "fire" },
		-- poison
		{ over_time = { condition = "poison", total = { 320, 400 }, every = 2 }, chance = 15, range = 7, radius = 1, effect = "poison area", missile = "poison", aim = "target" },
	},

	armor = 22, defense = 15, mitigation = 1.22,
	defenses = {
		{ heals = { 200, 300 }, chance = 30, effect = "blue magic" },
		{ invisible = 10, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "Dragon Hatchling", chance = 20 },
	},
})
