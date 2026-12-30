monster("Pirate Buccaneer", {
	health = 425, experience = 250, speed = 109,
	outfit = { look = 97 },
	corpse = 18190,
	mana = 595, convinceable = true, illusionable = true,

	bestiary = {
		number = 249, class = "human", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Nargor, Tyrsung on the ship, Yalahar Foreign Quarter, Krailos Steppe and The Cave.",
	},

	retarget = { every = 4, chance = 15 },
	prefers = { nearest = 100 },
	flees_below = 20,
	avoids = { "fire", "energy", "poison" },

	says = { "Give up!", "Hiyaa", "Plundeeeeer!" },

	loot = {
		{ 2920, chance = 10.19 }, -- torch
		{ "gold coin", chance = 67.74, count = 59 },
		{ "worn leather boots", chance = 9.9 },
		{ "sabre", chance = 10.1 },
		{ "throwing knife", chance = 9, count = 5 },
		{ "plate armor", chance = 1.13 },
		{ "battle shield", chance = 3.85 },
		{ 5090, chance = 1 }, -- treasure map
		{ "rum flask", chance = 0.12 },
		{ 5792, chance = 0.04 }, -- die
		{ "pirate backpack", chance = 0.43 },
		{ "pirate shirt", chance = 1.2 },
		{ "hook", chance = 0.45 },
		{ "eye patch", chance = 0.42 },
		{ "peg leg", chance = 0.51 },
		{ "strong health potion", chance = 0.67 },
		{ "compass", chance = 9.78 },
	},

	resists = { physical = -5, energy = -5, earth = 10, fire = -5, ice = -5, holy = 10, death = -5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 160 } },
		{ element = "physical", damage = { 0, 100 }, chance = 20, range = 4, missile = "throwing knife" },
	},

	armor = 16, defense = 30, mitigation = 1.65,
})
