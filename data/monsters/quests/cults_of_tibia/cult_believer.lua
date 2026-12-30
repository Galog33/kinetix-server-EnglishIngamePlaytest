monster("Cult Believer", {
	health = 975, experience = 850, speed = 130,
	outfit = { look = 132, head = 98, body = 96, legs = 39, feet = 38, addons = 1 },
	corpse = 22017,
	pushes_creatures = false,

	bestiary = {
		number = 1512, class = "human", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Forbidden Temple (Carlin).",
	},

	retarget = { every = 4, chance = 20 },
	avoids = { "fire", "energy", "poison" },

	says = { "Death to the unbelievers!" },

	loot = {
		{ 3031, chance = 100, count = 70 }, -- gold coin
		{ 3577, chance = 12.9, count = 2 }, -- meat
		{ 239, chance = 5.98 }, -- great health potion
		{ "cultish robe", chance = 4.24 },
		{ 3028, chance = 2.53 }, -- small diamond
		{ "small amethyst", chance = 2.48 },
		{ "small emerald", chance = 2.44 },
		{ 3572, chance = 1 }, -- scarf
		{ 3048, chance = 0.204, count = 2 }, -- might ring
		{ "piggy bank", chance = 0.0648 },
	},

	resists = { energy = 10, earth = 10, fire = 10, ice = 10, holy = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 10, 250 } },
	},

	armor = 30, defense = 50, mitigation = 1.87,
	defenses = {
		{ heals = { 150, 200 }, every = 4, chance = 25, effect = "blue magic" },
	},
})
