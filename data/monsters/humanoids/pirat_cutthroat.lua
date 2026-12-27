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
	flees_below = 1,
	avoids = { "poison" },

	loot = {
		{ "great health potion", chance = 44.81, count = 4 },
		{ "ice rapier", chance = 25.95 },
		{ "knight axe", chance = 12.5 },
		{ "crystal sword", chance = 19.42 },
		{ "pirate coin", chance = 17.81, count = 10 },
		{ "crowbar", chance = 7.81 },
		{ "knight armor", chance = 9.55 },
		{ "focus cape", chance = 8.25 },
		{ "pirat's tail", chance = 2.12 },
		{ "shark fins", chance = 1.75 },
	},

	resists = { physical = 10, energy = 20, earth = -20 },
	immune = { "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "physical", damage = { 110, 190 }, chance = 18, length = 4, spread = 3, effect = "groundshaker" },
		{ element = "energy", damage = { 120, 175 }, chance = 10, radius = 3, effect = "energy hit" },
	},

	armor = 72, defense = 68, mitigation = 1.88,
})
