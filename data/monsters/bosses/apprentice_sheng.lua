monster("Apprentice Sheng", {
	description = "Apprentice Sheng",
	health = 95, experience = 150, speed = 85,
	outfit = { look = 23 },
	corpse = 5981,
	reward_boss = true,

	retarget = { every = 5, chance = 8 },
	distance = 4, flees_below = 20,

	says = {
		"I will protect the secrets of my master!",
		"Kaplar!",
		"This isle will become ours alone",
		"You already know too much.",
	},

	loot = {
		{ "minotaur leather" },
		{ 3046, chance = 76 }, -- magic light wand
		{ "gold coin", chance = 38, count = 10 },
		{ 2920, chance = 30, count = 2 }, -- torch
		{ "meat", chance = 25 }, -- ASSUMED(15.40): the chance
		{ "leather legs", chance = 23 },
		{ 3595, chance = 7.69 }, -- carrot
		{ "leather helmet", chance = 7.69 },
		{ "knife", chance = 7.69 },
		{ "minotaur horn", chance = 6.6 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 10 } },
		{ leaves = "energy field", every = 1, chance = 8, range = 7, radius = 1, missile = "energy", aim = "target" },
		{ element = "energy", damage = { 0, 25 }, every = 1, chance = 14, range = 7, effect = "energy area", missile = "energy ball" },
		{ element = "fire", damage = { 0, 45 }, chance = 10, range = 7, effect = "fire area", missile = "fire" },
	},

	armor = 12, defense = 13,
	defenses = {
		{ heals = { 10, 20 }, every = 4, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "Hyaena", every = 5, chance = 30 },
	},
})
