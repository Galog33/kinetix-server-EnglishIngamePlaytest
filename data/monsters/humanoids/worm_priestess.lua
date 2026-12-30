monster("Worm Priestess", {
	health = 1100, experience = 1500, speed = 99,
	outfit = { look = 613 },
	corpse = 21099,
	illusionable = true,

	bestiary = {
		number = 1053, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Oramond/Southern Plains, Minotaur Hills, Oramond Dungeon (depending on Magistrate votes), Underground Glooth Factory, Oramond Fury Dungeon.",
	},

	prefers = { nearest = 100 },
	distance = 4, flees_below = 200,
	avoids = { "fire", "energy", "poison" },

	says = {
		"An enemy of the worm shall become his food!",
		"The great worm will swallow you!",
		"From the earthy depths he comes and brings freedom!",
	},

	loot = {
		{ 3031, count = 150 }, -- gold coin
		{ 3035, chance = 41.13, count = 3 }, -- platinum coin
		{ 11473, chance = 15.85 }, -- purple robe
		{ 237, chance = 12.38, count = 3 }, -- strong mana potion
		{ 3066, chance = 11.47 }, -- snakebite rod
		{ 7425, chance = 5.21 }, -- taurus mace
		{ 2920, chance = 4.76 }, -- torch
		{ 5878, chance = 4.64 }, -- minotaur leather
		{ 11472, chance = 2.94, count = 2 }, -- minotaur horn
		{ 3033, chance = 2.5, count = 2 }, -- small amethyst
		{ 9057, chance = 2.46, count = 2 }, -- small topaz
		{ "small sapphire", chance = 2.44, count = 2 },
		{ 3028, chance = 2.43, count = 2 }, -- small diamond
		{ 3032, chance = 2.37, count = 2 }, -- small emerald
		{ 3030, chance = 2.2, count = 2 }, -- small ruby
		{ 5912, chance = 1.82 }, -- blue piece of cloth
		{ 8082, chance = 1.59 }, -- underworld rod
		{ 5910, chance = 1.4 }, -- green piece of cloth
		{ 5911, chance = 1.35 }, -- red piece of cloth
		{ 3037, chance = 0.56 }, -- yellow gem
		{ 3039, chance = 0.43 }, -- red gem
		{ 7401, chance = 0.16 }, -- minotaur trophy
	},

	resists = { earth = 20, fire = 10, ice = 5, death = 5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", skill = 50, attack = 50 },
		{ element = "life drain", damage = { 50, 130 }, chance = 24, range = 7, missile = "small stone" },
		{ element = "energy", damage = { 100, 165 }, chance = 16, range = 4, effect = "poison area", missile = "small earth" },
		{ "worm priestess paralyze", chance = 12 },
		{ element = "death", damage = { 115, 200 }, chance = 10, range = 7, radius = 3, effect = "death area", missile = "death", aim = "target" },
		{ element = "earth", damage = { 200, 300 }, chance = 13, range = 7, radius = 4, effect = "poison hit", missile = "small earth", aim = "target" },
	},

	armor = 38, defense = 20, mitigation = 2.18,
	defenses = {
		{ heals = { 100, 150 }, chance = 8, effect = "red magic" },
		{ "haste", chance = 9 },
	},
})
