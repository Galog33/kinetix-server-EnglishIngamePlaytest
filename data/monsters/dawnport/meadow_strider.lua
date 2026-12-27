monster("Meadow Strider", {
	health = 100, experience = 50, speed = 68,
	outfit = { look = 530 },
	corpse = 21450,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	flees_below = 10,

	loot = {
		{ 3003, chance = 4.53 }, -- rope
		{ 3031, count = 10 }, -- gold coin
		{ 3492, chance = 14.28, count = 2 }, -- worm
		{ 3578, chance = 25.18, count = 2 }, -- fish
		{ 3577, chance = 25.25 }, -- meat
		{ 17461, chance = 6.06 }, -- marsh stalker beak
		{ 647, chance = 0.16 }, -- seeds
		{ 17462, chance = 8.98 }, -- marsh stalker feather
		{ 3285, chance = 7.64 }, -- longsword
		{ 3286, chance = 8.31 }, -- mace
		{ 3276, chance = 6.66 }, -- hatchet
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 10, attack = 13 },
		{ element = "physical", damage = { 0, 10 }, chance = 11, range = 7, effect = "explosion", missile = "small stone" },
	},

	armor = 1, defense = 2,
	defenses = {
		{ hastens = { by = 0.192, lasts = 5 }, chance = 13, effect = "hit area" },
	},
})
