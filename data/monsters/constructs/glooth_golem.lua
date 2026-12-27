monster("Glooth Golem", {
	health = 2700, experience = 1606, speed = 130,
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
		{ 5880, chance = 0.53 }, -- iron ore
		{ 21183, chance = 0.72 }, -- glooth amulet
		{ 21170, chance = 1.72 }, -- gearwheel chain
		{ 21165, chance = 0.37 }, -- rubber cap
		{ 3031, count = 200 }, -- gold coin
		{ 21755, chance = 1.47 }, -- bronze gear wheel
		{ 8775, chance = 0.69 }, -- gear wheel
		{ 21143, chance = 1.97 }, -- glooth sandwich
		{ 3035, chance = 6.01, count = 4 }, -- platinum coin
		{ 21103, chance = 2.84 }, -- glooth injection tube
		{ 7643, chance = 4.47 }, -- ultimate health potion
		{ 238, chance = 9.28 }, -- great mana potion
		{ 21167, chance = 0.69 }, -- heat core
		{ 21179, chance = 0.44 }, -- glooth blade
		{ 21178, chance = 0.23 }, -- glooth club
		{ 21180, chance = 0.29 }, -- glooth axe
		{ 3037, chance = 0.73 }, -- yellow gem
		{ 9057, chance = 1.56, count = 4 }, -- small topaz
		{ 3032, chance = 1.59, count = 4 }, -- small emerald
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

	armor = 43, defense = 45, mitigation = 1.37,
	defenses = {
		{ hastens = { by = 0.404, lasts = 4 }, chance = 13, effect = "red magic" },
		{ heals = { 200, 250 }, chance = 20, effect = "blue magic" },
	},
})
