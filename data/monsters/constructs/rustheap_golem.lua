monster("Rustheap Golem", {
	health = 2800, experience = 2350, speed = 125,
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
		{ 3031, count = 290 }, -- gold coin
		{ 3035, chance = 58.31, count = 3 }, -- platinum coin
		{ 21196, chance = 14.98 }, -- necromantic rust
		{ 236, chance = 7.47, count = 2 }, -- strong health potion
		{ 237, chance = 7.17, count = 2 }, -- strong mana potion
		{ 9016, chance = 5.86 }, -- flask of rust remover
		{ 8899, chance = 4.23 }, -- slightly rusted legs
		{ 8896, chance = 3.46 }, -- slightly rusted armor
		{ 21755, chance = 3.02 }, -- bronze gear wheel
		{ 953, chance = 2.95 }, -- nail
		{ 21170, chance = 2.93 }, -- gearwheel chain
		{ 3279, chance = 2.52 }, -- war hammer
		{ 3026, chance = 1.97 }, -- white pearl
		{ 3027, chance = 1.63 }, -- black pearl
		{ 5880, chance = 1.46 }, -- iron ore
		{ 21171, chance = 0.909 }, -- metal bat
		{ 7452, chance = 0.509 }, -- spiked squelcher
	},

	resists = { physical = -5, energy = -5, fire = 70, ["life drain"] = 100, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 118, attack = 50 },
		{ "rustheap golem electrify", chance = 11, range = 7 },
		{ "frazzlemaw paralyze", chance = 10 },
		{ "rustheap golem wave", damage = { 100, 210 }, chance = 9 },
	},

	armor = 46, defense = 45, mitigation = 2,
	defenses = {
		{ hastens = { by = 0.428, lasts = 6 }, chance = 11, effect = "blue magic" },
	},
})
