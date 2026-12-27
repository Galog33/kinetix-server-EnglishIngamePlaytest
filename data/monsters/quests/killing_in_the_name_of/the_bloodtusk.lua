monster("The Bloodtusk", {
	description = "the Bloodtusk",
	health = 600, experience = 300, speed = 95,
	outfit = { look = 199 },
	corpse = 6074,

	retarget = { every = 5, chance = 8 },
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 3031, count = 99 }, -- gold coin
		{ 10321, count = 2 }, -- mammoth tusk
		{ 3035, count = 5 }, -- platinum coin
		{ 7432, chance = 63 }, -- furry club
		{ 5911, chance = 60 }, -- red piece of cloth
		{ 3443, chance = 55 }, -- tusk shield
		{ 3044, chance = 41, count = 4 }, -- tusk
		{ 7463, chance = 18 }, -- mammoth fur cape
	},

	resists = { earth = 15, fire = -10, ice = -10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 120 } },
	},

	armor = 40, defense = 57,
})
