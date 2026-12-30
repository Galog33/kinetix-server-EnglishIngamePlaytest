monster("Glooth Golem", {
	health = 2700, experience = 1930, speed = 130,
	outfit = { look = 600 },
	race = "venom",
	corpse = 20972,

	bestiary = {
		number = 1038, class = "construct", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Glooth Factory, Underground Glooth Factory, Rathleton Sewers, Jaccus Maxxens Dungeon, Oramond Dungeon (depending on Magistrate votes).",
	},

	retarget = { every = 5, chance = 8 },
	avoids = { "fire", "energy" },

	says = { "*slosh*", "*clank*" },

	loot = {
		{ 3031, count = 200 }, -- gold coin
		{ 3035, chance = 59.5, count = 4 }, -- platinum coin
		{ 21103, chance = 15.1 }, -- glooth injection tube
		{ 238, chance = 12 }, -- great mana potion
		{ 21143, chance = 10.2 }, -- glooth sandwich
		{ 3032, chance = 8.17, count = 4 }, -- small emerald
		{ 9057, chance = 7.86, count = 4 }, -- small topaz
		{ 7643, chance = 4.47 }, -- ultimate health potion
		{ 21755, chance = 3.1 }, -- bronze gear wheel
		{ 5880, chance = 1.98 }, -- iron ore
		{ 8775, chance = 1.79 }, -- gear wheel
		{ 21180, chance = 1.5 }, -- glooth axe
		{ "glooth spear", chance = 1.47 },
		{ 21183, chance = 1.47 }, -- glooth amulet
		{ 21179, chance = 1.47 }, -- glooth blade
		{ 21167, chance = 1.37 }, -- heat core
		{ 21178, chance = 1.06 }, -- glooth club
		{ 21165, chance = 1.03 }, -- rubber cap
		{ 21170, chance = 0.937 }, -- gearwheel chain
		{ 3037, chance = 0.73 }, -- yellow gem
		{ "green gem", chance = 0.069 },
	},

	resists = { physical = 5, energy = 5, earth = 100, fire = -5, holy = 15, death = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 60, attack = 50 },
		{ "melee", skill = 86, attack = 100, chance = 2 },
		{ element = "energy", damage = { 125, 245 }, chance = 25, range = 7, missile = "energy" },
		{ "war golem skill reducer", chance = 16 },
		{ "war golem electrify", chance = 9, range = 7 },
	},

	armor = 43, defense = 45, mitigation = 2.18,
	defenses = {
		{ hastens = { by = 0.404, lasts = 4 }, chance = 13, effect = "red magic" },
		{ heals = { 200, 250 }, chance = 20, effect = "blue magic" },
	},
})
