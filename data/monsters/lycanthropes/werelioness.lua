monster("Werelioness", {
	health = 3000, experience = 2300, speed = 110,
	outfit = { look = 1301, body = 2, feet = 94 },
	corpse = 34185,

	bestiary = {
		number = 1966, class = "lycanthrope", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Lion Sanctum.",
	},

	retarget = { every = 2, chance = 20 },
	prefers = {},
	flees_below = 5,

	loot = {
		{ "platinum coin", count = 5 },
		{ "gold coin", count = 60 },
		{ "small enchanted sapphire", chance = 5, count = 2 },
		{ "black pearl", chance = 5, count = 2 },
		{ "ham", chance = 5, count = 2 },
		{ "meat", chance = 5, count = 2 },
		{ "soul orb", chance = 5, count = 2 },
		{ "white pearl", chance = 1.5, count = 2 },
		{ "ankh", chance = 5 },
		{ "crystal sword", chance = 5 },
		{ "serpent sword", chance = 5 },
		{ "rapier", chance = 5 },
		{ "lion's mane", chance = 5 },
		{ "lightning headband", chance = 1.5 },
		{ "steel helmet", chance = 1.5 },
		{ "doublet", chance = 1.5 },
		{ "ivory carving", chance = 1.5 },
		{ "magma legs", chance = 0.5 },
		{ "crown helmet", chance = 0.5 },
		{ "white silk flower", chance = 0.2 },
		{ "lion figurine", chance = 0.1 },
	},

	resists = { earth = 40, fire = 35, ice = -25, holy = -5, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ element = "holy", damage = { 300, 410 }, chance = 10, range = 3, effect = "holy area" },
		{ element = "holy", damage = { 170, 350 }, chance = 10, range = 3, missile = "holy" },
		{ element = "fire", damage = { 250, 300 }, chance = 10, length = 4, effect = "fire area" },
	},

	armor = 38, defense = 40, mitigation = 0.91,
	defenses = {
		{ heals = { 100, 150 }, chance = 20, effect = "blue magic" },
	},
})
