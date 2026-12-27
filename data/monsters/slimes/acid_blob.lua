monster("Acid Blob", {
	health = 250, experience = 250, speed = 60,
	outfit = { look = 314 },
	race = "venom",
	corpse = 9049,
	pushes_creatures = false, prey = false,

	bestiary = {
		number = 513, class = "slime", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Alchemist Quarter, Deeper Banuta.",
	},

	retarget = false,
	steady = 85,
	avoids = { "fire", "energy" },

	says = { "Kzzchhhh" },

	loot = {
		{ "glob of acid slime", chance = 18.52 },
	},

	resists = { energy = -10, earth = 100, fire = -10, ice = 20, death = 100 },

	attacks = {
		{ "melee", damage = { 0, 80 } },
		{ element = "earth", damage = { 10, 20 }, chance = 30, radius = 4, effect = "poison hit" },
		{ element = "earth", damage = { 40, 60 }, chance = 15, length = 5, spread = 3, effect = "green rings" },
		{ element = "earth", damage = 0, chance = 10, range = 7, missile = "poison" },
	},

	armor = 3, defense = 1, mitigation = 0.25,

	summons = {
		most = 3,
		{ "Acid Blob", chance = 10 },
	},
})
