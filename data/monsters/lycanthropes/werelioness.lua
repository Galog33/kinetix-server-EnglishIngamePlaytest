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

	says = { "Groarr!", "I protect the pride!", "The curse has no power here!" },

	loot = {
		{ "platinum coin", count = 5 },
		{ "gold coin", count = 60 },
		{ "ham", chance = 70.4 },
		{ "soul orb", chance = 17.3 },
		{ "meat", chance = 16.9 },
		{ "lion's mane", chance = 13.9 },
		{ "rapier", chance = 11.5 },
		{ "leather helmet", chance = 9.92 },
		{ "crystal sword", chance = 9.39 },
		{ "small enchanted sapphire", chance = 8.69, count = 6 },
		{ "ankh", chance = 8.22 },
		{ "black pearl", chance = 7.2 },
		{ "serpent sword", chance = 5 },
		{ "steel helmet", chance = 3.18 },
		{ "white pearl", chance = 3.09 },
		{ "ivory carving", chance = 3.03 },
		{ "lightning headband", chance = 1.5 },
		{ "moonlight crystals", chance = 1.24 },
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

	armor = 38, defense = 40, mitigation = 1.44,
	defenses = {
		{ heals = { 100, 150 }, chance = 20, effect = "blue magic" },
	},
})
