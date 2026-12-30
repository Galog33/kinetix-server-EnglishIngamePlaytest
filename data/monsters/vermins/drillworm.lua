monster("Drillworm", {
	health = 1500, experience = 1200, speed = 110,
	outfit = { look = 527 },
	race = "venom",
	corpse = 17425,

	bestiary = {
		number = 878, class = "vermin", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Drillworm Caves, Lower Spike, Lost Dwarf version of the Forsaken Mine, Oramond Factory Raids and Warzone 4.",
	},

	retarget = { every = 4, chance = 20 },
	prefers = { nearest = 100 },
	avoids = { "fire" },

	says = { "Krrrk!", "Knarrrk!" },

	loot = {
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 50 },
		{ "lump of earth", chance = 15 },
		{ 12600, chance = 12.13 }, -- coal
		{ "green crystal splinter", chance = 9.78 },
		{ "blue crystal splinter", chance = 9.61 },
		{ "brown crystal splinter", chance = 9.26 },
		{ "vein of ore", chance = 7.28 },
		{ "pulverized ore", chance = 5.4 },
		{ 3456, chance = 5.28 }, -- pick
		{ "drill bolt", chance = 4.87, count = 2 },
		{ "worm", chance = 4.58, count = 5 },
		{ 3097, chance = 2.43 }, -- dwarven ring
		{ "terra amulet", chance = 2.36 },
		{ "iron ore", chance = 1.75 },
		{ "clay lump", chance = 0.7 },
		{ "spiked squelcher", chance = 0.54 },
	},

	resists = { energy = 15, earth = 100, fire = -5, ice = 16, holy = 15, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 }, over_time = { condition = "poison", total = 100, every = 4 } },
		{ slows = { by = 0.6, lasts = 15 }, chance = 15, length = 8, spread = 3, effect = "red magic" },
		{ element = "earth", damage = { 150, 300 }, chance = 10, length = 8, spread = 3, effect = "poison hit" },
		{ element = "earth", damage = { 100, 150 }, chance = 15, radius = 3, effect = "poison area", aim = "target" },
	},

	armor = 41, defense = 35, mitigation = 2,
})
