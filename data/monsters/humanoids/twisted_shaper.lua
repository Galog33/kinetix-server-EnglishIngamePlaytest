monster("Twisted Shaper", {
	health = 2500, experience = 2050, speed = 140,
	outfit = { look = 932, head = 105, feet = 94, addons = 1 },
	corpse = 25068,
	pushes_creatures = false,

	bestiary = {
		number = 1322, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Astral Shaper Dungeon, Old Masonry, small dungeon under the Formorgar Mines.",
	},

	retarget = false,
	avoids = { "fire", "energy" },

	says = { "Ti Jezz Kur Tar!" },

	loot = {
		{ 3031, chance = 80.32, count = 222 }, -- gold coin
		{ 3035, chance = 74.5, count = 2 }, -- platinum coin
		{ 24383, chance = 20, count = 2 }, -- cave turnip
		{ 24385, chance = 20 }, -- cracked alabaster vase
		{ 24384, chance = 17 }, -- ancient belt buckle
		{ 24387, chance = 14.58 }, -- tarnished rhino figurine
		{ 3577, chance = 10 }, -- meat
		{ 3051, chance = 7.66 }, -- energy ring
		{ 239, chance = 7.3 }, -- great health potion
		{ 3030, chance = 5.6 }, -- small ruby
		{ 24390, chance = 5.59 }, -- ancient coin
		{ 3725, chance = 5, count = 3 }, -- brown mushroom
		{ 5021, chance = 5, count = 5 }, -- orichalcum pearl
		{ "vortex bolt", chance = 4.96, count = 4 },
		{ 22193, chance = 4.9 }, -- onyx chip
		{ 3073, chance = 3.81 }, -- wand of cosmic energy
		{ "gemmed figurine", chance = 0.964 },
		{ 3055, chance = 0.37 }, -- platinum amulet
		{ "piggy bank", chance = 0.191 },
		{ "piece of marble rock", chance = 0.0477 },
	},

	resists = { physical = 5, energy = -5, earth = 40, fire = -5, ice = 30, holy = 30, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "physical", damage = { 50, 100 }, chance = 10, range = 7, effect = "energy hit", missile = "energy" },
		{ element = "life drain", damage = { 0, 100 }, chance = 35, length = 5, effect = "red magic" },
		{ element = "mana drain", damage = { 50, 100 }, chance = 8, radius = 7, effect = "blue magic" },
		{ slows = { by = 0.44, lasts = 7 }, chance = 9, effect = "giant ice" },
	},

	armor = 35, defense = 25, mitigation = 1.87,
	defenses = {
		{ heals = { 400, 500 }, chance = 15, effect = "blue magic" },
	},
})
