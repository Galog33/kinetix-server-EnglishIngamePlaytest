monster("Rottie the Rotworm", {
	description = "Rottie the Rotworm",
	health = 65, experience = 40, speed = 90,
	outfit = { look = 26 },
	corpse = 5967,
	reward_boss = true, pushes_items = false, pushes_creatures = false,

	retarget = false,

	loot = {
		{ 3492, chance = 32.5, count = 5 }, -- worm
		{ "lump of dirt", chance = 10 }, -- ASSUMED(15.40): the chance
		{ 3031, chance = 6.23, count = 30 }, -- gold coin
		{ 3286, chance = 3.335 }, -- mace
		{ 3264, chance = 3.335 }, -- sword
		{ 3577, chance = 3.26, count = 2 }, -- meat
		{ 3582, chance = 3.16, count = 2 }, -- ham
		{ 3430, chance = 2.85 }, -- copper shield
		{ 3374, chance = 1.25 }, -- legion helmet
		{ 3300, chance = 0.9 }, -- katana
	},

	attacks = {
		{ "melee", skill = 30, attack = 30 },
	},

	armor = 8, defense = 11, mitigation = 0.61,
})
