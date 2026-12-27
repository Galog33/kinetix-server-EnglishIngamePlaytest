monster("Minotaur Invader", {
	health = 1850, experience = 1600, speed = 120,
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
		{ 3031, chance = 59.64, count = 160 }, -- gold coin
		{ 11472, chance = 8.33, count = 2 }, -- minotaur horn
		{ 11482, chance = 5.04 }, -- piece of warrior armor
		{ 5878, chance = 1 }, -- minotaur leather
		{ 7401, chance = 0.09 }, -- minotaur trophy
	},

	resists = { fire = 20, ice = -10, holy = 10, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 350 } },
	},

	armor = 40, defense = 20, mitigation = 1.76,
})
