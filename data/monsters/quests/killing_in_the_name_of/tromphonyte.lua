monster("Tromphonyte", {
	description = "Tromphonyte",
	health = 3000, experience = 1300, speed = 120,
	outfit = { look = 381 },
	corpse = 12325,
	reward_boss = true,

	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 12314 }, -- hollow stampor hoof
		{ 3370 }, -- knight armor
		{ 3035, count = 13 }, -- platinum coin
		{ 9057, count = 5 }, -- small topaz
		{ 12312 }, -- stampor horn
		{ 12313, count = 2 }, -- stampor talons
		{ 236, count = 2 }, -- strong health potion
		{ 237, count = 2 }, -- strong mana potion
		{ 7452, chance = 50 }, -- spiked squelcher
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 215 } },
		{ element = "physical", damage = { 170, 300 }, chance = 15, radius = 3, effect = "groundshaker" },
		{ element = "life drain", damage = { 90, 130 }, chance = 15, missile = "small stone" },
		{ "stampor skill reducer", chance = 10, range = 5 },
	},

	mitigation = 1.77,
	defenses = {
		{ heals = { 90, 120 }, chance = 15, effect = "blue magic" },
	},
})
