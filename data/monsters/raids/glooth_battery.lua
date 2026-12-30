monster("Glooth Battery", {
	health = 8000, experience = 3000, speed = 0,
	outfit = { item = 20710 },
	corpse = 21940,
	pushes_items = false, pushes_creatures = false,

	distance = 4,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 3035, chance = 77.3, count = 5 }, -- platinum coin
		{ 239, chance = 10 }, -- great health potion
		{ "great mana potion", chance = 9.36 },
		{ "flask of rust remover", chance = 6.4 },
		{ "gear wheel", chance = 4.93 },
		{ "gearwheel chain", chance = 4.93 },
		{ "iron ore", chance = 2.46 },
		{ "war crystal", chance = 1.97 },
		{ "heat core", chance = 1.97 },
		{ 9064, chance = 1.5 }, -- crystal pedestal
		{ 21169, chance = 1 }, -- metal spats
		{ "steel boots", chance = 0.985 },
		{ "alloy legs", chance = 0.493 },
		{ "mastermind potion", chance = 0.493 },
	},

	resists = { energy = 25, earth = 1, fire = 25, ice = 25, holy = 25 },

	attacks = {
		{ element = "earth", damage = { 206, 252 }, chance = 10, radius = 6, effect = "green rings" },
	},

	armor = 30, defense = 30,
	defenses = {
		{ heals = { 133, 454 }, every = 4, chance = 15, effect = "blue magic" },
	},
})
