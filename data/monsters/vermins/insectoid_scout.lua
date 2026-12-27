monster("Insectoid Scout", {
	health = 230, experience = 150, speed = 101,
	outfit = { look = 403 },
	race = "venom",
	corpse = 12525,
	pushes_creatures = false, prey = false,

	bestiary = {
		number = 732, class = "vermin", kills = { 25, 250, 500 }, points = 15, stars = 2, occurrence = "rare",
		places = "West and south of Greenshore.",
	},

	retarget = false,
	prefers = { nearest = 100 },

	says = { "Klk! Klk!", "Chrrr! Chrr!" },

	loot = {
		{ "gold coin", chance = 80, count = 80 },
		{ 3093, chance = 0.1 }, -- club ring
		{ "ripper lance", chance = 0.85 },
		{ "health potion", chance = 0.28 },
	},

	resists = { physical = 5, energy = -5, earth = 20, fire = -10, ice = -10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 74 }, over_time = { condition = "poison", total = 60, every = 4 } },
	},

	armor = 27, defense = 15, mitigation = 0.56,
})
