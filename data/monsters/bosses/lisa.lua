monster("Lisa", {
	description = "Lisa",
	health = 55000, experience = 18000, speed = 100,
	outfit = { look = 604 },
	race = "venom",
	corpse = 20988,
	reward_boss = true,

	boss = { number = 1059, rank = "bane" },

	retarget = { every = 2, chance = 3 },
	avoids = { "fire", "energy" },

	loot = {
		{ "gold coin", chance = 75 }, -- ASSUMED(15.40): the chance
		{ "bowl of glooth soup", chance = 55, count = 5 },
		{ "glooth sandwich", chance = 34.5, count = 5 },
		{ "great health potion", chance = 33, count = 5 },
		{ "great mana potion", chance = 33, count = 5 },
		{ "great spirit potion", chance = 33, count = 5 },
		{ "glooth steak", chance = 28, count = 5 },
		{ "slimy leaf tentacle", chance = 22, count = 3 },
		{ "small amethyst", chance = 21, count = 5 },
		{ "small emerald", chance = 20.8 },
		{ "small sapphire", chance = 18.9 },
		{ "small diamond", chance = 18, count = 5 },
		{ "small ruby", chance = 16, count = 5 },
		{ "small topaz", chance = 14.8, count = 5 },
		{ "glooth club", chance = 10.5 },
		{ "glooth spear", chance = 9.9 },
		{ "glooth whip", chance = 9.5 },
		{ "glooth amulet", chance = 9 },
		{ "glooth axe", chance = 8 },
		{ "glooth blade", chance = 7 },
		{ "glooth cape", chance = 6 },
		{ 3039, chance = 2.6 }, -- red gem
		{ "yellow gem", chance = 2.5 },
		{ "lisa's doll", chance = 0.3 },
	},

	resists = { energy = 10, earth = 100, fire = -5, ice = 20, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 150, attack = 100, over_time = { condition = "poison", total = 900, every = 4 } },
		{ element = "life drain", damage = { 200, 400 }, chance = 20, range = 7, radius = 1, effect = "death area", missile = "green star", aim = "target" },
		{ chance = 15, range = 7, radius = 6, effect = "big plants", missile = "small earth", aim = "target" },
		{ chance = 15, range = 7, radius = 6, effect = "plant attack", missile = "small earth", aim = "target" },
		{ element = "mana drain", damage = { 100, 200 }, chance = 13, radius = 8, effect = "poison area" },
		{ "lisa paralyze", chance = 12 },
		{ "lisa skill reducer", chance = 15 },
		{ "lisa wave", damage = { 400, 900 }, chance = 11 },
	},

	armor = 15, defense = 25,
	defenses = {
		{ "lisa summon", chance = 5 },
		{ "lisa heal", every = 1 },
	},
})
