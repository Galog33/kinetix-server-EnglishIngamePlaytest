monster("Pirate Marauder", {
	health = 210, experience = 125, speed = 105,
	outfit = { look = 93 },
	corpse = 18202,
	mana = 490, convinceable = true, illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 247, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Nargor, Tyrsung, Yalahar, Krailos Steppe, The Cave.",
	},

	retarget = { every = 4, chance = 15 },
	prefers = { nearest = 100 },
	flees_below = 20,
	avoids = { "fire", "energy", "poison" },

	says = { "Plundeeeeer!", "Hiyaa!", "Give up!" },

	loot = {
		{ 2920, chance = 9.88 }, -- torch
		{ "gold coin", chance = 77.67, count = 40 },
		{ "spear", chance = 5.14, count = 2 },
		{ "chain armor", chance = 3 },
		{ "plate shield", chance = 5 },
		{ 5090, chance = 0.91 }, -- treasure map
		{ "rum flask", chance = 0.11 },
		{ 5792, chance = 0.09 }, -- die
		{ "bandana", chance = 0.88 },
		{ "pirate bag", chance = 0.43 },
		{ "empty goldfish bowl", chance = 0.08 },
		{ "hook", chance = 0.52 },
		{ "eye patch", chance = 0.53 },
		{ "peg leg", chance = 0.52 },
		{ "compass", chance = 9.72 },
	},

	resists = { energy = -3, earth = 10, fire = -10, holy = 20, death = -5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 140 } },
		{ element = "physical", damage = { 0, 40 }, chance = 15, range = 7, missile = "spear" },
	},

	armor = 8, defense = 15, mitigation = 0.89,
})
