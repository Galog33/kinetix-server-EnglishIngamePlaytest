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
		{ 3035, chance = 55.5, count = 2 }, -- platinum coin
		{ 21182, chance = 13.8 }, -- glob of glooth
		{ 3030, chance = 5.76, count = 3 }, -- small ruby
		{ 3029, chance = 5.64, count = 3 }, -- small sapphire
		{ 3032, chance = 5.61, count = 3 }, -- small emerald
		{ 3033, chance = 5.52, count = 3 }, -- small amethyst
		{ 9057, chance = 5.47, count = 3 }, -- small topaz
		{ 3028, chance = 5.47, count = 3 }, -- small diamond
		{ 21180, chance = 2.73 }, -- glooth axe
		{ 21178, chance = 2.69 }, -- glooth club
		{ 21179, chance = 2.62 }, -- glooth blade
		{ 3034, chance = 2.35 }, -- talon
		{ 21158, chance = 1.61 }, -- glooth spear
		{ 3037, chance = 1.55, count = 2 }, -- yellow gem
		{ 8084, chance = 0.954 }, -- springsprout rod
		{ 21183, chance = 0.949 }, -- glooth amulet
		{ 3065, chance = 0.688 }, -- terra rod
		{ 21164, chance = 0.21 }, -- glooth cape
		{ 3038, chance = 0.1 }, -- green gem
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

	armor = 53, defense = 25, mitigation = 2.31,
	defenses = {
		{ heals = { 100, 150 }, chance = 6, effect = "green magic" },
	},
})
