monster("Rot Elemental", {
	health = 850, experience = 750, speed = 115,
	outfit = { look = 615 },
	race = "venom",
	corpse = 21110,
	light = { level = 3, color = 143 },

	bestiary = {
		number = 1055, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Rathleton Sewers, Glooth Factory, Lower Rathleton, Oramond/Western Plains, Jaccus Maxxen's Dungeon.",
	},

	retarget = { every = 2, chance = 2 },
	avoids = { "fire", "energy" },

	says = { "*splib*", "*glibb*" },

	loot = {
		{ 3031, count = 80 }, -- gold coin
		{ 21182, chance = 14.1 }, -- glob of glooth
		{ 3035, chance = 10.39 }, -- platinum coin
		{ 236, chance = 10.31 }, -- strong health potion
		{ 237, chance = 9.99 }, -- strong mana potion
		{ 9057, chance = 5.44, count = 2 }, -- small topaz
		{ 3029, chance = 5.26 }, -- small sapphire
		{ 3032, chance = 4.96, count = 2 }, -- small emerald
		{ 21158, chance = 4.64 }, -- glooth spear
		{ 3052, chance = 1.63 }, -- life ring
		{ 21183, chance = 0.13 }, -- glooth amulet
		{ 3038, chance = 0.08 }, -- green gem
		{ "stone skin amulet", chance = 0.0682 },
		{ 21180, chance = 0.06 }, -- glooth axe
	},

	resists = { physical = 10, energy = -5, earth = 100, ice = 30, holy = 20, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 58, attack = 50, over_time = { condition = "poison", total = 280, every = 4 } },
		{ element = "earth", damage = { 150, 250 }, chance = 13, range = 7, radius = 3, effect = "poison area", missile = "glooth spear", aim = "target" },
		{ element = "earth", damage = { 150, 230 }, chance = 15, length = 6, effect = "poison area" },
		-- poison
		{ over_time = { condition = "poison", total = { 200, 300 }, every = 2 }, chance = 10, range = 7, effect = "poison area", missile = "poison" },
		{ "rot elemental paralyze", chance = 11 },
	},

	armor = 41, defense = 15, mitigation = 1.69,
	defenses = {
		{ heals = { 40, 60 }, chance = 7, effect = "blue magic" },
		{ hastens = { by = 0.47, lasts = 7 }, chance = 9, effect = "smoke" },
	},
})
