monster("Hirintror", {
	description = "Hirintror",
	health = 1500, experience = 800, speed = 95,
	outfit = { look = 261 },
	race = "undead",
	corpse = 7282,
	reward_boss = true, pushes_creatures = false,

	boss = { number = 967, rank = "nemesis" },

	retarget = { every = 2, chance = 5 },

	says = { "Srk.", "Krss!", "Chrrk! Krk!", "snirr!" },

	loot = {
		{ 19363, chance = 0.2 }, -- runic ice shield
		{ 3031, chance = 70, count = 100 }, -- gold coin
		{ 19083, chance = 0.2 }, -- silver raid token
		{ 19362, chance = 0.2 }, -- icicle bow
		{ 3373, chance = 1.2 }, -- strange helmet
		{ 3284, chance = 2.2 }, -- ice rapier
		{ 7290, chance = 4.2 }, -- shard
		{ 7441, chance = 2.2 }, -- ice cube
		{ 819, chance = 3.2 }, -- glacier shoes
		{ 829, chance = 1.2 }, -- glacier mask
		{ 7449, chance = 0.9 }, -- crystal sword
		{ 5912, chance = 0.9 }, -- blue piece of cloth
		{ 237, chance = 20, count = 5 }, -- strong mana potion
		{ 236, chance = 2, count = 5 }, -- strong health potion
		{ 3028, chance = 2, count = 5 }, -- small diamond
		{ 3035, chance = 20 }, -- platinum coin
	},

	resists = { energy = -20, fire = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 140, attack = 40 },
		{ "hirintror freeze", chance = 15 },
		{ element = "ice", damage = { 75, 150 }, chance = 15, range = 7, radius = 3, effect = "blocked hit", missile = "ice", aim = "target" },
		{ "ice golem paralyze", chance = 11 },
		{ "hirintror skill reducer", chance = 10 },
	},

	armor = 25, defense = 26, mitigation = 1.18,
	defenses = {
		{ "hirintror summon", chance = 18 },
	},
})
