monster("Rustheap Golem", {
	health = 2800, experience = 2100, speed = 125,
	outfit = { look = 603 },
	race = "venom",
	corpse = 20984,

	bestiary = {
		number = 1041, class = "construct", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Workshop Quarter, Glooth Factory, Underground Glooth Factory, Oramond Dungeon (depending on Magistrate votes), Jaccus Maxxens Dungeon.",
	},

	retarget = { every = 2, chance = 5 },
	avoids = { "fire" },

	says = { "*clatter*", "*krrk*", "*frzzp*" },

	loot = {
		{ 953, chance = 1.95 }, -- nail
		{ 9016, chance = 5.86 }, -- flask of rust remover
		{ 21196, chance = 14.98 }, -- necromantic rust
		{ 3031, count = 290 }, -- gold coin
		{ 5880, chance = 0.33 }, -- iron ore
		{ 21755, chance = 1.95 }, -- bronze gear wheel
		{ 3035, chance = 58.31, count = 3 }, -- platinum coin
		{ 3026, chance = 1.3 }, -- white pearl
		{ 3027, chance = 1.63 }, -- black pearl
		{ 236, chance = 10.1, count = 2 }, -- strong health potion
		{ 237, chance = 7.17, count = 2 }, -- strong mana potion
		{ 3279, chance = 3.58 }, -- war hammer
		{ 7452, chance = 0.33 }, -- spiked squelcher
		{ 21171, chance = 0.33 }, -- metal bat
		{ 21170, chance = 2.93 }, -- gearwheel chain
		{ 8896, chance = 5.86 }, -- slightly rusted armor
		{ 8899, chance = 4.23 }, -- slightly rusted legs
	},

	resists = { physical = -5, energy = -5, fire = 70, ["life drain"] = 100, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 118, attack = 50 },
		{ "rustheap golem electrify", chance = 11, range = 7 },
		{ "frazzlemaw paralyze", chance = 10 },
		{ "rustheap golem wave", damage = { 100, 210 }, chance = 9 },
	},

	armor = 40, defense = 45,
	defenses = {
		{ hastens = { by = 0.428, lasts = 6 }, chance = 11, effect = "blue magic" },
	},
})
