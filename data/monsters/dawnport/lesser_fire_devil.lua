monster("Lesser Fire Devil", {
	health = 175, experience = 110, speed = 75,
	outfit = { look = 40 },
	corpse = 5985,
	mana = 530, summonable = true, convinceable = true, illusionable = true, pushes_creatures = false,

	retarget = { every = 2, chance = 5 },
	prefers = { nearest = 100 },
	distance = 4,

	loot = {
		{ 3147, chance = 21.05 }, -- blank rune
		{ 3031, count = 10 }, -- gold coin
		{ 11513, chance = 22.81 }, -- small pitchfork
		{ 2920, chance = 1.75 }, -- torch
		{ 2920, chance = 1.75 }, -- torch
	},

	resists = { energy = 10, fire = 35 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 10, attack = 25 },
		{ element = "fire", damage = { 24, 36 }, chance = 5, range = 7, radius = 4, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "fire", damage = { 4, 12 }, chance = 35, range = 7, radius = 2, effect = "fire attack", missile = "fire", aim = "target" },
	},

	armor = 9, defense = 9, mitigation = 0.38,
})
