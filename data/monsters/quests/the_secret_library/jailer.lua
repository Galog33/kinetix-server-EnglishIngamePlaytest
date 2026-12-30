monster("Jailer", {
	description = "Jailer",
	health = 65, experience = 45, speed = 75,
	outfit = { look = 298 },
	race = "undead",
	corpse = 5972,
	reward_boss = true, pushes_creatures = false, shy = true,

	boss = { number = 1577, rank = "bane" },

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	loot = {
		{ "gold coin", count = 60 },
		{ "gold coin", count = 40 },
		{ "white mushroom", chance = 15 }, -- ASSUMED(15.40): the chance
		{ 3115, chance = 11 }, -- bone. ASSUMED(15.40): the chance
		{ "pelvis bone", chance = 9.3 }, -- ASSUMED(15.40): the chance
		{ "brown mushroom", chance = 7 }, -- ASSUMED(15.40): the chance
		{ "mace", chance = 4.8 }, -- ASSUMED(15.40): the chance
		{ 3264, chance = 4.5 }, -- sword. ASSUMED(15.40): the chance
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "physical", damage = { 0, 180 }, every = 1, chance = 15, range = 7, effect = "poff", missile = "snowball" },
		{ element = "energy", damage = { 0, 175 }, every = 1, chance = 12, length = 3, effect = "poff" },
	},

	armor = 28, defense = 33,
})
