monster("Minotaur Cult Follower", {
	health = 1600, experience = 950, speed = 115,
	outfit = { look = 25 },
	corpse = 5969,
	pushes_creatures = false,

	bestiary = {
		number = 1508, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Minotaurs Cult Cave",
	},

	retarget = false,
	steady = 95,
	avoids = { "fire", "energy", "poison" },

	says = { "We will rule!" },

	loot = {
		{ "gold coin", count = 150 },
		{ "platinum coin", chance = 65.25, count = 3 },
		{ "ham", chance = 59.41 },
		{ "cowbell", chance = 22.48 },
		{ "plate shield", chance = 20.71 },
		{ "plate shield", chance = 20.02 },
		{ "bronze amulet", chance = 15.14 },
		{ "cultish robe", chance = 14.72 },
		{ "minotaur horn", chance = 14.55, count = 2 },
		{ "mino shield", chance = 12.67 },
		{ "great health potion", chance = 11.84 },
		{ "minotaur leather", chance = 11.53 },
		{ "meat", chance = 8.02 },
		{ "small ruby", chance = 3.69, count = 2 },
		{ "small emerald", chance = 3.41, count = 2 },
		{ 3098, chance = 3.19 }, -- ring of healing
		{ "small topaz", chance = 3.17, count = 2 },
		{ "small amethyst", chance = 2.95, count = 2 },
		{ "mino lance", chance = 1.81 },
		{ "gold ingot", chance = 0.998 },
		{ "red piece of cloth", chance = 0.81 },
		{ "warrior helmet", chance = 0.57 },
		{ "yellow gem", chance = 0.28 },
		{ 7401, chance = 0.185 }, -- minotaur trophy
		{ 3039, chance = 0.17 }, -- red gem
	},

	resists = { fire = 20, ice = -10, holy = 10, death = -10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 240 } },
		{ element = "physical", damage = { 110, 210 }, chance = 20, radius = 3, effect = "groundshaker" },
	},

	armor = 32, defense = 25, mitigation = 1.96,
	defenses = {
		{ heals = { 100, 200 }, every = 1, chance = 20, effect = "blue magic" },
	},
})
