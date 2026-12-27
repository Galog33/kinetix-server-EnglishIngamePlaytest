monster("Blood Beast", {
	health = 1600, experience = 1000, speed = 110,
	outfit = { look = 602 },
	race = "venom",
	corpse = 20980,

	bestiary = {
		number = 1040, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Oramond/Southern Plains, Lower Rathleton, Oramond/Western Plains, Underground Glooth Factory, Jaccus Maxxen's Dungeon.",
	},

	retarget = { every = 2, chance = 4 },
	avoids = { "fire" },

	says = { "Roarr!" },

	loot = {
		{ 21178, chance = 2.01 }, -- glooth club
		{ 9640, chance = 3.08 }, -- poisonous slime
		{ 21146, chance = 2.72 }, -- glooth steak
		{ 3031, count = 139 }, -- gold coin
		{ 21194, chance = 1.04 }, -- slime heart
		{ 236, chance = 7.71 }, -- strong health potion
		{ 7366, chance = 1.29, count = 5 }, -- viper star
		{ 21183, chance = 0.25 }, -- glooth amulet
		{ 21179, chance = 0.21 }, -- glooth blade
		{ 21178, chance = 0.21 }, -- glooth club
		{ 21180, chance = 0.25 }, -- glooth axe
		{ 21158, chance = 0.28 }, -- glooth spear
	},

	resists = { energy = 10, earth = 100, fire = -10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", skill = 82, attack = 50, over_time = { condition = "poison", total = 260, every = 4 } },
		{ element = "earth", damage = { 65, 105 }, chance = 10, range = 5, effect = "poison area", missile = "green star" },
		-- poison
		{ over_time = { condition = "poison", total = { 300, 400 }, every = 2 }, chance = 17, radius = 4, effect = "green magic" },
	},

	armor = 32, defense = 36, mitigation = 1.18,
	defenses = {
		{ hastens = { by = 0.314, lasts = 6 }, chance = 8, effect = "red magic" },
		{ heals = { 80, 120 }, chance = 7, effect = "blue magic" },
	},
})
