monster("Minotaur Occultist", {
	health = 125, experience = 100, speed = 85,
	outfit = { look = 23 },
	corpse = 5981,
	illusionable = true, pushes_creatures = false,

	prefers = { nearest = 100 },
	distance = 4,

	loot = {
		{ 3031, count = 21 }, -- gold coin
		{ 3595, chance = 35, count = 4 }, -- carrot
		{ 17824, chance = 12 }, -- swampling club
		{ 3046, chance = 10 }, -- magic light wand. ASSUMED(15.40): the chance
		{ 11472, chance = 10 }, -- minotaur horn
		{ 3559, chance = 9 }, -- leather legs
		{ 268, chance = 3.5 }, -- mana potion
		{ 2920, chance = 3.5 }, -- torch
		{ 3355, chance = 1.8 }, -- leather helmet
		{ 11473, chance = 1.8 }, -- purple robe
	},

	resists = { energy = 10, fire = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 10 } },
		{ element = "energy", damage = { 0, 20 }, chance = 15, range = 7, effect = "energy hit", missile = "energy" },
		{ element = "fire", damage = { 0, 20 }, chance = 15, range = 7, effect = "fire area", missile = "fire" },
		{ leaves = "energy field", chance = 10, range = 7, missile = "energy ball" },
	},

	armor = 8, defense = 10, mitigation = 0.64,
})
