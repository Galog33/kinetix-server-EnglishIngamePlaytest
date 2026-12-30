monster("Zulazza the Corruptor", {
	description = "Zulazza the Corruptor",
	health = 46500, experience = 10000, speed = 145,
	outfit = { look = 334 },
	corpse = 10190,
	reward_boss = true,

	boss = { number = 628, rank = "nemesis" },

	retarget = { every = 2, chance = 10 },
	flees_below = 1500, steady = 80,

	says = {
		"I'm Zulazza, and you won't forget me that fazzt.",
		"Oh, HE will take revenge on zzizz azzault when you zztep in front of HIZZ fazze!",
		"Zzaion is our last zztand! I will not leave wizzout a fight!",
		"Behind zze Great Gate liezz your doom!",
	},

	loot = {
		{ 8894, chance = 50.5 }, -- heavily rusted armor
		{ 3031, chance = 49.65, count = 100 }, -- gold coin
		{ 3035, chance = 41.325, count = 30 }, -- platinum coin
		{ 9058, chance = 33, count = 4 }, -- gold ingot
		{ 239, chance = 30.5 }, -- great health potion
		{ 3041, chance = 30.5 }, -- blue gem
		{ "great spirit potion", chance = 30.4 },
		{ 281, chance = 28, count = 2 }, -- giant shimmering pearl (green)
		{ 3036, chance = 25.5 }, -- violet gem
		{ 3038, chance = 20.5 }, -- green gem
		{ 238, chance = 20.5 }, -- great mana potion
		{ 5944, chance = 19.25, count = 4 }, -- soul orb
		{ 3428, chance = 15.5 }, -- tower shield
		{ 3037, chance = 15.5 }, -- yellow gem
		{ "slightly rusted armor", chance = 13.3 },
		{ 7643, chance = 10.5 }, -- ultimate health potion
		{ 3039, chance = 10.5 }, -- red gem
		{ 7440, chance = 10.5 }, -- mastermind potion
		{ 3010, chance = 10.5 }, -- emerald bangle
		{ 7366, chance = 8.1, count = 67 }, -- viper star
		{ "zaoan halberd", chance = 5.6 }, -- ASSUMED(15.40): the chance
		{ 10201, chance = 5.5 }, -- dragon scale boots
		{ 8054, chance = 5.5 }, -- earthborn titan armor
		{ 3414, chance = 5.5 }, -- mastermind shield
		{ 8063, chance = 5.5 }, -- paladin armor
		{ 3415, chance = 5.5 }, -- guardian shield
	},

	resists = { energy = 100, earth = 70, ice = 20, holy = 20, death = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 200, attack = 200 },
		{ element = "physical", damage = { 500, 800 }, chance = 40, length = 8, spread = 3, effect = "death area" },
		{ element = "earth", damage = { 300, 800 }, chance = 30, radius = 3, effect = "poison area" },
		{ element = "mana drain", damage = { 50, 130 }, chance = 25, range = 7, effect = "green magic" },
		{ slows = { by = 0.5, lasts = 20 }, chance = 20, range = 7, effect = "red magic" },
	},

	armor = 96, defense = 119,
	defenses = {
		{ heals = { 2000, 3000 }, chance = 20, effect = "blue magic" },
	},
})
