monster("Munster", {
	description = "Munster",
	health = 58, experience = 35, speed = 100,
	outfit = { look = 56 },
	corpse = 3994,
	reward_boss = true,

	retarget = { every = 10, chance = 5 },
	flees_below = 10, steady = 80,
	avoids = { "fire", "energy", "poison" },

	says = { "Meep!", "Meeeeep!" },

	loot = {
		{ 3337, chance = 87 }, -- bone club
		{ 3031, chance = 71, count = 22 }, -- gold coin
		{ 3607, chance = 56 }, -- cheese
		{ 3492, chance = 51, count = 4 }, -- worm
		{ 3598, chance = 2.5, count = 2 }, -- cookie
		{ 5792, chance = 0.25 }, -- die
	},

	attacks = {
		{ "melee", damage = { 0, 15 } },
	},

	armor = 2, defense = 4,

	summons = {
		most = 2,
		{ "Rat", chance = 20 },
	},
})
