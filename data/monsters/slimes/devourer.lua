monster("Devourer", {
	health = 1900, experience = 1755, speed = 100,
	outfit = { look = 617 },
	race = "venom",
	corpse = 21113,
	light = { level = 4, color = 139 },

	bestiary = {
		number = 1056, class = "slime", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Rathleton Sewers, Lower Rathleton, Oramond/Western Plains, Underground Glooth Factory, Jaccus Maxxen's Dungeon.",
	},

	retarget = false,
	avoids = { "fire", "energy" },

	says = { "*gulp*", "*Bruaarrr!*", "*omnnommm nomm*" },

	loot = {
		{ 3031, count = 165 }, -- gold coin
		{ 3035, chance = 9.1, count = 2 }, -- platinum coin
		{ 21182, chance = 1.67 }, -- glob of glooth
		{ 3034, chance = 0.94 }, -- talon
		{ 3029, chance = 1.17, count = 3 }, -- small sapphire
		{ 3033, chance = 1.03, count = 3 }, -- small amethyst
		{ 9057, chance = 1.03, count = 3 }, -- small topaz
		{ 3032, chance = 1.17, count = 3 }, -- small emerald
		{ 3030, chance = 1.19, count = 3 }, -- small ruby
		{ 3028, chance = 1.05, count = 3 }, -- small diamond
		{ 3037, chance = 1.09 }, -- yellow gem
		{ 3038, chance = 0.1 }, -- green gem
		{ 21164, chance = 0.21 }, -- glooth cape
		{ 21183, chance = 0.13 }, -- glooth amulet
		{ 21179, chance = 0.35 }, -- glooth blade
		{ 21178, chance = 0.51 }, -- glooth club
		{ 21180, chance = 0.39 }, -- glooth axe
		{ 21158, chance = 0.37 }, -- glooth spear
		{ 8084, chance = 0.25 }, -- springsprout rod
		{ 3065, chance = 0.26 }, -- terra rod
	},

	resists = { energy = -5, earth = 100, ice = 15, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 62, attack = 50, over_time = { condition = "poison", total = 360, every = 4 } },
		{ element = "life drain", damage = { 40, 125 }, chance = 10, range = 7, effect = "red magic", missile = "poison" },
		{ element = "earth", damage = { 50, 160 }, chance = 8, range = 7, effect = "green rings", missile = "poison" },
		{ "devourer wave", damage = { 50, 150 }, chance = 5 },
		{ "devourer paralyze", chance = 9 },
		{ element = "earth", damage = { 50, 150 }, chance = 11, length = 1, effect = "smoke" },
		{ element = "earth", damage = { 120, 135 }, chance = 7, radius = 4, effect = "green rings" },
	},

	armor = 45, defense = 25, mitigation = 1.46,
	defenses = {
		{ heals = { 100, 150 }, chance = 6, effect = "green magic" },
	},
})
