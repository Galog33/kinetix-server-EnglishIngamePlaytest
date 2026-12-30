monster("The Pale Count", {
	description = "The Pale Count",
	health = 50000, experience = 28000, speed = 250,
	outfit = { look = 557, addons = 2 },
	corpse = 18953,
	reward_boss = true,

	boss = { number = 972, rank = "nemesis" },

	retarget = { every = 5, chance = 8 },

	says = {
		"Feel the hungry kiss of death!",
		"The monsters in the mirror will come eat your dreams.",
		"Your pitiful life has come to an end!",
		"I will squish you like a maggot and suck you dry!",
		"Yield to the inevitable!",
		"Some day I shall see my beautiful face in a mirror again.",
	},

	loot = {
		{ 3031, chance = 1000, count = 100 }, -- gold coin
		{ 8192 }, -- vampire lord token
		{ 18927 }, -- vampire's cape chain
		{ 3035, count = 5 }, -- platinum coin
		{ 11449, chance = 50 }, -- blood preservation
		{ 9685, chance = 50 }, -- vampire teeth
		{ 237, chance = 50, count = 3 }, -- strong mana potion
		{ 236, chance = 50, count = 3 }, -- strong health potion
		{ 3028, chance = 50, count = 5 }, -- small diamond
		{ 3027, chance = 50, count = 5 }, -- black pearl
		{ 3029, chance = 50, count = 5 }, -- small sapphire
		{ 3032, chance = 50, count = 5 }, -- small emerald
		{ "small ruby", chance = 15.3 },
		{ "small amethyst", chance = 13.6, count = 5 },
		{ "small topaz", chance = 11.9 },
		{ 3049, chance = 10 }, -- stealth ring
		{ 3098, chance = 10 }, -- ring of healing
		{ 5909, chance = 10 }, -- white piece of cloth
		{ 5911, chance = 10 }, -- red piece of cloth
		{ 5912, chance = 10 }, -- blue piece of cloth
		{ 3326, chance = 10 }, -- epee
		{ 3036, chance = 10 }, -- violet gem
		{ 18936, chance = 5 }, -- vampire count's medal
		{ 18935, chance = 5 }, -- vampire's signet ring
		{ 19083, chance = 5 }, -- silver raid token
		{ 7427, chance = 5 }, -- chaos mace
		{ 7419, chance = 5 }, -- dreaded cleaver
		{ 8075, chance = 5 }, -- spellbook of lost souls
		{ 19373, chance = 5 }, -- haunted mirror piece
		{ 3434, chance = 5 }, -- vampire shield
		{ 19374, chance = 5 }, -- vampire silk slippers
		{ "blue gem", chance = 2.7 },
		{ "bloody edge", chance = 1.2 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = 30, fire = 15, ice = 30, holy = -10, death = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", skill = 80, attack = 120 },
		{ slows = { by = 0.6, lasts = 1.5 }, every = 1, chance = 17, range = 7, radius = 4, effect = "red magic", aim = "target" },
		{ element = "ice", damage = { 130, 350 }, chance = 21, range = 6, radius = 2, effect = "giant ice", missile = "small ice", aim = "target" },
		{ element = "mana drain", damage = { 60, 120 }, chance = 15, range = 7, effect = "biting plant", missile = "earth" },
	},

	armor = 75, defense = 75,

	summons = {
		most = 1,
		{ "Nightfiend", chance = 10 },
	},
})
