monster("Glooth Anemone", {
	health = 2400, experience = 1755, speed = 90,
	outfit = { look = 604 },
	race = "venom",
	corpse = 20988,

	bestiary = {
		number = 1042, class = "plant", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Rathleton Sewers, Underground Glooth Factory, Jaccus Maxxen's Dungeon.",
	},

	retarget = { every = 2, chance = 3 },
	avoids = { "fire" },

	says = { "*shglib*" },

	loot = {
		{ 3031, count = 170 }, -- gold coin
		{ 3035, chance = 57.32, count = 3 }, -- platinum coin
		{ 21197, chance = 18.3 }, -- slimy leaf tentacle
		{ 21144, chance = 10.3 }, -- bowl of glooth soup
		{ 9057, chance = 8.07, count = 4 }, -- small topaz
		{ 3032, chance = 7.91, count = 4 }, -- small emerald
		{ 3030, chance = 7.81, count = 4 }, -- small ruby
		{ 236, chance = 6.69, count = 2 }, -- strong health potion
		{ 237, chance = 6.69, count = 2 }, -- strong mana potion
		{ 21172, chance = 4.04 }, -- glooth whip
		{ 3732, chance = 3.18 }, -- green mushroom
		{ 7643, chance = 2.03, count = 2 }, -- ultimate health potion
		{ 21178, chance = 0.985 }, -- glooth club
		{ 21158, chance = 0.978 }, -- glooth spear
		{ 21183, chance = 0.974 }, -- glooth amulet
		{ 21180, chance = 0.96 }, -- glooth axe
		{ 21179, chance = 0.925 }, -- glooth blade
		{ 21164, chance = 0.766 }, -- glooth cape
	},

	resists = { energy = 10, earth = 100, fire = -5, death = 35 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 60, attack = 50 },
		{ element = "earth", damage = { 100, 200 }, chance = 9, range = 7, radius = 4, effect = "poison hit", missile = "glooth spear", aim = "target" },
		{ element = "life drain", damage = { 50, 100 }, chance = 7, range = 7, radius = 1, effect = "red magic", missile = "poison", aim = "target" },
		{ element = "earth", damage = 0, chance = 10, radius = 5, effect = "red magic" },
	},

	armor = 42, defense = 25, mitigation = 1.61,
	defenses = {
		{ heals = { 50, 100 }, chance = 9, effect = "green magic" },
		{ "glooth anemone summon", chance = 14 },
	},
})
