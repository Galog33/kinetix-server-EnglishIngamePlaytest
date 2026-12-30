monster("Chizzoron the Distorter", {
	description = "Chizzoron the Distorter",
	health = 16000, experience = 4000, speed = 130,
	outfit = { look = 340 },
	corpse = 10399,
	reward_boss = true,

	boss = { number = 629, rank = "nemesis" },

	retarget = { every = 2, chance = 10 },
	avoids = { "fire", "energy" },

	says = {
		"Humanzzz! Leave Zzaion at onzzzze!",
		"I pray to my mazzterzz, the mighty dragonzzz!",
		"You are not worzzy to touch zzizz zzacred ground!",
	},

	loot = {
		{ 5881 }, -- lizard scale
		{ 9058, chance = 71.55, count = 2 }, -- gold ingot
		{ 3031, chance = 69.825, count = 100 }, -- gold coin
		{ 3031, chance = 69.825, count = 10 }, -- gold coin
		{ "platinum coin", chance = 39.5 },
		{ "great mana potion", chance = 32.6 },
		{ 3038, chance = 16.3 }, -- green gem
		{ "small topaz", chance = 13.5 },
		{ "blue gem", chance = 13.5 },
		{ "small diamond", chance = 11.5 },
		{ 3053, chance = 11.025 }, -- time ring
		{ 3032, chance = 5.75 }, -- small emerald
		{ 239, chance = 5.75 }, -- great health potion
		{ 3386, chance = 5.75 }, -- dragon scale mail
		{ "greenwood coat", chance = 2.8 }, -- ASSUMED(15.40): the chance
		{ "swamplair armor", chance = 2.33 },
		{ "crystal boots", chance = 0.3 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = 20, earth = 100, ice = 20, holy = 10, death = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 60, attack = 130 },
		{ element = "earth", damage = { 0, 430 }, chance = 20, range = 7, radius = 1, effect = "poison area", missile = "poison", aim = "target" },
		{ element = "fire", damage = { 0, 874 }, chance = 10, effect = "fire area", missile = "fire" },
		{ element = "physical", damage = { 300, 646 }, chance = 15, radius = 3, effect = "poff" },
		{ element = "life drain", damage = { 148, 250 }, chance = 15, range = 7, effect = "red magic" },
	},

	armor = 70, defense = 85,

	summons = {
		most = 2,
		{ "Lizard Dragon Priest", chance = 10 },
	},
})
