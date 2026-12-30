monster("Ron the Ripper", {
	description = "Ron the Ripper",
	health = 1500, experience = 500, speed = 120,
	outfit = { look = 151, head = 95, body = 94, legs = 117, feet = 59, addons = 1 },
	corpse = 18221,
	reward_boss = true,

	retarget = false,
	flees_below = 250, steady = 50,

	says = { "Muahaha!" },

	loot = {
		{ 6101 }, -- ron the ripper's sabre
		{ 3031, count = 128 }, -- gold coin
		{ 3114, chance = 81, count = 2 }, -- skull
		{ 3357, chance = 63 }, -- plate armor
		{ 3267, chance = 45 }, -- dagger
		{ 239, chance = 18 }, -- great health potion
		{ 3370, chance = 18 }, -- knight armor
		{ 3577, chance = 18 }, -- meat
		{ 5926, chance = 18 }, -- pirate backpack
		{ 3028, chance = 9 }, -- small diamond
		{ "double axe", chance = 6.4 }, -- ASSUMED(15.40): the chance
		{ "very old piece of paper", chance = 3 }, -- ASSUMED(15.40): the chance
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 } },
		{ element = "physical", damage = { 0, 160 }, every = 4, chance = 60, missile = "throwing knife" },
	},

	armor = 35, defense = 50, mitigation = 1.91,
	defenses = {
		{ heals = { 50, 150 }, every = 4, chance = 25, effect = "blue magic" },
	},
})
