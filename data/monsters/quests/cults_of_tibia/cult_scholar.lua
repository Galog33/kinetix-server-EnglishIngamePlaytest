monster("Cult Scholar", {
	health = 1650, experience = 1100, speed = 130,
	outfit = { look = 145, head = 19, body = 77, legs = 3, feet = 20, addons = 1 },
	corpse = 22017,
	pushes_creatures = false,

	bestiary = {
		number = 1514, class = "human", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "Forbidden Temple (Carlin).",
	},

	retarget = { every = 4, chance = 20 },
	avoids = { "fire", "energy", "poison" },

	says = { "The Secrets are ours alone!" },

	loot = {
		{ 3031, chance = 100, count = 70 }, -- gold coin
		{ 3577, chance = 10.4 }, -- meat
		{ 239, chance = 6.26 }, -- great health potion
		{ "cultish robe", chance = 5.49 },
		{ "small amethyst", chance = 2.54 },
		{ "small emerald", chance = 2.46 },
		{ 3028, chance = 2.26 }, -- small diamond
		{ 3572, chance = 1 }, -- scarf
		{ 3048, chance = 0.7, count = 2 }, -- might ring
		{ "piggy bank", chance = 0.013 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 20, energy = 30, earth = 30, fire = 30, ice = 30, holy = 30, death = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 10, 580 } },
	},

	armor = 30, defense = 50, mitigation = 1.87,
	defenses = {
		{ heals = { 20, 80 }, every = 4, chance = 25, effect = "blue magic" },
	},
})
