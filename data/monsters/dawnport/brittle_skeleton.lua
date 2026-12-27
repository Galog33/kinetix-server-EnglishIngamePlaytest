monster("Brittle Skeleton", {
	health = 50, experience = 35, speed = 73,
	outfit = { look = 33 },
	race = "undead",
	corpse = 5972,
	mana = 300, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },

	loot = {
		{ 3115, chance = 49.87 }, -- bone
		{ 3411, chance = 2.92 }, -- brass shield
		{ 3031, count = 5 }, -- gold coin
		{ 3276, chance = 4.77 }, -- hatchet
		{ 3286, chance = 4.77 }, -- mace
		{ 11481, chance = 9.28 }, -- pelvis bone
		{ 3378, chance = 2.92 }, -- studded armor
		{ 3264, chance = 6.1 }, -- sword
		{ 2920, chance = 10.61 }, -- torch
		{ 3367, chance = 3.98 }, -- viking helmet
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 10, attack = 18 },
		{ element = "life drain", damage = { 7, 13 }, chance = 8, range = 7, missile = "sudden death" },
	},

	armor = 2, defense = 9, mitigation = 0.23,
})
