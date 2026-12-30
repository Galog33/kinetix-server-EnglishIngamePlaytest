monster("Woodling", {
	health = 80, experience = 40, speed = 65,
	outfit = { look = 535 },
	corpse = 21446,
	illusionable = true,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	loot = {
		{ 3031, count = 12 }, -- gold coin
		{ 17822, chance = 20.25 }, -- swampling moss
		{ 3723, chance = 18.2, count = 4 }, -- white mushroom
		{ 17823, chance = 14.5 }, -- piece of swampling wood
		{ 21470, chance = 9.45, count = 10 }, -- simple arrow
		{ 3003, chance = 5.7 }, -- rope
		{ 3378, chance = 4.95 }, -- studded armor
		{ "hatchet", chance = 3.07 },
		{ 3426, chance = 2.67 }, -- studded shield
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 10, attack = 14 },
		{ "woodling paralyze", chance = 10 },
		{ element = "earth", damage = { 4, 9 }, chance = 15, range = 3, effect = "insects", missile = "small earth" },
	},

	armor = 2, defense = 2,
})
