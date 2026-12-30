monster("Pirat Cutthroat", {
	health = 2600, experience = 1800, speed = 160,
	outfit = { look = 1346, head = 2, body = 96, legs = 78, feet = 96, addons = 1 },
	corpse = 35372,
	pushes_creatures = false,

	bestiary = {
		number = 2036, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Darashia, Krailos Steppe, Liberty Bay, Pirat Mines, Port Hope, Thais, The Wreckoning.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "poison" },

	says = { "Yo Ho Ho!", "Shiver me timbers!", "Rat in hell!" },

	loot = {
		{ "great health potion", chance = 20.3, count = 4 },
		{ "ice rapier", chance = 12.9 },
		{ "crystal sword", chance = 8.38 },
		{ "pirate coin", chance = 7, count = 10 },
		{ "pirat's tail", chance = 4.86 },
		{ "knight axe", chance = 4.75 },
		{ "crowbar", chance = 4.69 },
		{ "shark fins", chance = 4.08 },
		{ "knight armor", chance = 3.09 },
		{ "focus cape", chance = 1.95 },
	},

	resists = { physical = 10, energy = 20, earth = -20 },
	immune = { "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "physical", damage = { 110, 190 }, chance = 18, length = 4, spread = 3, effect = "groundshaker" },
		{ element = "energy", damage = { 120, 175 }, chance = 10, radius = 3, effect = "energy hit" },
	},

	armor = 72, defense = 68, mitigation = 2.99,
})
