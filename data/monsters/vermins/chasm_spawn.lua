monster("Chasm Spawn", {
	health = 4500, experience = 3600, speed = 115,
	outfit = { look = 1037 },
	corpse = 27563,

	bestiary = {
		number = 1546, class = "vermin", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Warzone 4",
	},

	retarget = { every = 5, chance = 8 },
	avoids = { "fire" },

	says = { "tzzzz tzzzz tzzzzz", "sloap sloap sloap" },

	loot = {
		{ "chasm spawn tail", chance = 64.89 },
		{ "chasm spawn head", chance = 33.39 },
		{ "wood mushroom", chance = 27.2, count = 5 },
		{ "chasm spawn abdomen", chance = 24.71 },
		{ "brown mushroom", chance = 19.68, count = 5 },
		{ "orange mushroom", chance = 15.14, count = 3 },
		{ "small enchanted emerald", chance = 11.04 },
		{ "small enchanted amethyst", chance = 8.17, count = 3 },
		{ "blue crystal shard", chance = 7.85 },
		{ "green crystal shard", chance = 7.85 },
		{ "violet crystal shard", chance = 4.69 },
		{ "suspicious device", chance = 2.13 },
		{ "mushroom backpack", chance = 0.61 },
	},

	resists = { fire = -30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 } },
		{ element = "earth", damage = { 5, 16 }, chance = 15, range = 7, missile = "poison" },
		{ element = "death", damage = { 30, 60 }, chance = 15, range = 7, missile = "death" },
		{ element = "death", damage = { 70, 160 }, chance = 15, range = 3, length = 3, spread = 3, effect = "death area" },
		{ "explosion rune", damage = { 50, 170 }, chance = 15 },
		{ element = "mana drain", damage = { 40, 60 }, chance = 10, range = 7 },
		{ "stone shower rune", damage = { 70, 140 }, chance = 10, range = 7 },
		{ element = "earth", damage = { 70, 140 }, chance = 10, length = 3, spread = 3, effect = "plant attack" },
	},

	armor = 74, defense = 5, mitigation = 3.08,
})
