monster("Dragon Hatchling", {
	health = 380, experience = 185, speed = 73,
	outfit = { look = 271 },
	corpse = 269,
	illusionable = true,

	bestiary = {
		number = 385, class = "dragon", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Thais Dragon Lair, beneath Fenrock, Darashia Dragon Lair, Venore Dragon Lair, Edron Dragon Lair, Dragonblaze Peaks, Krailos Steppe. Also summoned by Lizard Dragon Priests.",
	},

	flees_below = 20,
	avoids = { "energy", "poison" },

	says = { "Fchu?", "Rooawwrr" },

	loot = {
		{ "gold coin", chance = 95.54, count = 50 },
		{ "dragon ham", chance = 83.04 },
		{ "dragon's tail", chance = 4.76 },
		{ "health potion", chance = 0.47 },
	},

	resists = { energy = -5, earth = 75, fire = 100, ice = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 55 } },
		{ element = "fire", damage = { 60, 90 }, chance = 10, length = 5, spread = 2, effect = "fire area" },
		{ element = "fire", damage = { 30, 55 }, chance = 15, range = 7, radius = 4, effect = "fire area", missile = "fire", aim = "target" },
	},

	armor = 15, defense = 10, mitigation = 1.22,
	defenses = {
		{ heals = { 8, 33 }, chance = 15, effect = "blue magic" },
	},
})
