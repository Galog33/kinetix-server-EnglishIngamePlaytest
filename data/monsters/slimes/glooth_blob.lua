monster("Glooth Blob", {
	health = 750, experience = 700, speed = 80,
	outfit = { look = 614 },
	race = "venom",
	corpse = 21108,

	bestiary = {
		number = 1054, class = "slime", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Oramond/Western Plains, Lower Rathleton, Glooth Factory, Underground Glooth Factory, Rathleton Sewers.",
	},

	retarget = false,
	avoids = { "fire", "energy" },

	loot = {
		{ 3031, count = 70 }, -- gold coin
		{ 21182, chance = 15.41 }, -- glob of glooth
		{ 3029, chance = 3.31, count = 2 }, -- small sapphire
		{ 9057, chance = 3.42, count = 2 }, -- small topaz
		{ 21183, chance = 0.4 }, -- glooth amulet
		{ 21179, chance = 0.51 }, -- glooth blade
		{ 21178, chance = 0.58 }, -- glooth club
		{ 21180, chance = 0.56 }, -- glooth axe
	},

	resists = { energy = -10, earth = 100, fire = -10, ice = 20, death = 100 },

	attacks = {
		{ "melee", skill = 45, attack = 40, over_time = { condition = "poison", total = 280, every = 4 } },
		-- poison
		{ over_time = { condition = "poison", total = { 400, 480 }, every = 2 }, chance = 13, radius = 4, effect = "poison area" },
		{ element = "earth", damage = { 85, 180 }, chance = 11, radius = 3, effect = "green rings", missile = "envenomed arrow", aim = "target" },
		{ element = "earth", damage = { 60, 105 }, chance = 10, range = 7, effect = "poison area", missile = "poison" },
	},

	armor = 30, defense = 10, mitigation = 1.65,

	summons = {
		most = 2,
		{ "Glooth Blob", chance = 6 },
	},
})
