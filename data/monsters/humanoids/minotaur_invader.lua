monster("Minotaur Invader", {
	health = 1850, experience = 1760, speed = 120,
	outfit = { look = 29 },
	corpse = 5983,
	prey = false,

	bestiary = {
		number = 1109, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Second floor Glooth Underground Factory, east side during the Oramond Minotaurs raid.",
	},

	prefers = { nearest = 100 },
	avoids = { "fire" },

	says = { "For the victory!", "We will crush the enemy!" },

	loot = {
		{ 3031, chance = 100, count = 160 }, -- gold coin
		{ "platinum coin", chance = 49.6, count = 4 },
		{ 11482, chance = 15 }, -- piece of warrior armor
		{ "small topaz", chance = 10.2, count = 2 },
		{ 11472, chance = 8.33, count = 2 }, -- minotaur horn
		{ "small amethyst", chance = 5.18 },
		{ 5878, chance = 5.07 }, -- minotaur leather
		{ "small ruby", chance = 4.72 },
		{ "mooh'tah plate", chance = 0.923 },
		{ "blue piece of cloth", chance = 0.857 },
		{ "guardian shield", chance = 0.767 },
		{ 3039, chance = 0.743 }, -- red gem
		{ "red piece of cloth", chance = 0.593 },
		{ "knight axe", chance = 0.569 },
		{ "warrior helmet", chance = 0.539 },
		{ "titan axe", chance = 0.228 },
		{ "blue gem", chance = 0.168 },
		{ 7401, chance = 0.09 }, -- minotaur trophy
	},

	resists = { fire = 20, ice = -10, holy = 10, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 350 } },
	},

	armor = 40, defense = 20, mitigation = 2.81,
})
