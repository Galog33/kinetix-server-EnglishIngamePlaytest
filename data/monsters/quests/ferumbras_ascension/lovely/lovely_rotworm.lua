monster("Lovely Rotworm", {
	name = "Lonely Rotworm",
	health = 65, experience = 40, speed = 58,
	outfit = { look = 26 },
	corpse = 5967,
	mana = 305, pushes_items = false, pushes_creatures = false,

	retarget = false,

	loot = {
		{ 3031, chance = 71.77, count = 17 }, -- gold coin
		{ 3492, chance = 3.01, count = 3 }, -- worm
		{ 3577, chance = 19.94 }, -- meat
		{ 9692, chance = 9.99 }, -- lump of dirt
		{ 3582, chance = 20.13 }, -- ham
		{ 3264, chance = 3.11 }, -- sword
		{ 3286, chance = 4.54 }, -- mace
	},

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ice = 100, holy = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 30, attack = 20 },
	},

	armor = 8, defense = 11,
})
