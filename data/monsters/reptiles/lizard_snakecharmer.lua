monster("Lizard Snakecharmer", {
	health = 325, experience = 210, speed = 172,
	outfit = { look = 115 },
	corpse = 6041,
	illusionable = true, pushable = true, pushes_creatures = false,

	bestiary = {
		number = 115, class = "reptile", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Chor, Forbidden Temple.",
	},

	prefers = { nearest = 100 },
	distance = 4, flees_below = 15, steady = 80,
	avoids = { "fire", "energy" },

	says = { "I smeeeel warm blood!", "Shhhhhhh" },

	loot = {
		{ "gold coin", chance = 83.74, count = 55 },
		{ "small amethyst", chance = 0.52 },
		{ "yellow gem", chance = 0.15 },
		{ 3052, chance = 0.34 }, -- life ring
		{ "life crystal", chance = 1.43 },
		{ "terra rod", chance = 0.92 },
		{ "snakebite rod", chance = 0.23 },
		{ "cape", chance = 8.64 },
		{ "charmer's tiara", chance = 0.23 },
		{ "lizard leather", chance = 1.32 },
		{ "lizard scale", chance = 0.86 },
		{ "mana potion", chance = 0.86 },
	},

	resists = { physical = -10, energy = 20, earth = 100, fire = -10, ice = 20 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 30 } },
		-- poison
		{ over_time = { condition = "poison", total = { 100, 200 }, every = 2 }, chance = 15, range = 7, missile = "poison" },
		{ element = "earth", damage = { 50, 110 }, chance = 15, range = 7, radius = 1, effect = "green rings", missile = "poison", aim = "target" },
	},

	armor = 22, defense = 15, mitigation = 0.38,
	defenses = {
		{ heals = { 50, 100 }, chance = 50, effect = "blue magic" },
		{ invisible = 10, chance = 10, effect = "blue magic" },
	},

	summons = {
		most = 6,
		{ "cobra", chance = 20 },
	},
})
