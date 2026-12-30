monster("Darkfang", {
	description = "Darkfang",
	health = 4800, experience = 4000, speed = 125,
	outfit = { look = 308 },
	corpse = 18099,
	reward_boss = true,

	boss = { number = 1558, rank = "archfoe" },

	avoids = { "fire", "energy", "poison" },

	says = { "You are my next meal! Grrr!" },

	loot = {
		{ "gold coin", chance = 10000, count = 100 },
		{ "gold coin", chance = 10000, count = 100 },
		{ "platinum coin", chance = 10000, count = 10 },
		{ "berserk potion", chance = 10000, count = 3 },
		{ "black pearl", chance = 10000, count = 3 },
		{ "onyx chip", chance = 10000, count = 5 },
		{ "small enchanted sapphire", chance = 10000, count = 10 },
		{ "ultimate health potion", chance = 10000, count = 5 },
		{ "platinum amulet", chance = 10000 },
		{ "stone skin amulet", chance = 10000 },
		{ 3053, chance = 10000 }, -- time ring
		{ "troll green", chance = 10000, count = 2 },
		{ "werewolf fur", chance = 10000, count = 2 },
		{ "wolf paw", chance = 10000, count = 2 },
		{ 7394, chance = 10000 }, -- wolf trophy
		{ "moonlight crystals", chance = 2.5 }, -- ASSUMED(15.40): the chance
		{ "bonebreaker", chance = 0.4 },
		{ "dreaded cleaver", chance = 0.4 },
		{ "werewolf amulet", chance = 0.4 },
		{ "traditional sai", chance = 0.25 },
		{ "silver token", chance = 0.25 },
		{ "wolf backpack", chance = 0.1 },
	},

	resists = { energy = 20, earth = 70, fire = -5, ice = 10, death = 70 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 290 } },
		{ "werewolf skill reducer", chance = 15, range = 1 },
		{ element = "life drain", damage = { 100, 300 }, chance = 15, radius = 8, effect = "red sound" },
		{ element = "physical", damage = { 200, 340 }, chance = 18, radius = 3, effect = "groundshaker" },
		{ slows = { by = 0.6, lasts = 20 }, chance = 15, range = 7, effect = "red magic" },
	},

	armor = 40, defense = 45,
	defenses = {
		{ heals = { 150, 345 }, every = 4, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "Gloom Wolf", chance = 20 },
	},
})
