monster("Darkfang", {
	description = "Darkfang",
	health = 4800, experience = 4000, speed = 125,
	outfit = { look = 308 },
	corpse = 18099,
	reward_boss = true,

	boss = { number = 1558, rank = "archfoe" },

	avoids = { "fire", "energy", "poison" },

	says = { "You are my next meal! Grrr!" },

	-- TibiaWiki, from two bodies only.
	loot = {
		{ "gold coin", chance = 100, count = 100 },
		{ "platinum coin", chance = 100, count = 6 },
		{ "berserk potion", chance = 100, count = 2 },
		{ "black pearl", chance = 100, count = 4 },
		{ "onyx chip", chance = 50 },
		{ "small enchanted sapphire", chance = 100, count = 2 },
		{ "ultimate health potion", chance = 100, count = 2 },
		{ "platinum amulet", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "stone skin amulet", chance = 15 }, -- ASSUMED(15.40): the chance
		{ 3053, chance = 15 }, -- time ring. ASSUMED(15.40): the chance
		{ "troll green", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "werewolf fur", chance = 100 },
		{ "wolf paw", chance = 100 },
		{ 7394, chance = 15 }, -- wolf trophy. ASSUMED(15.40): the chance
		{ "moonlight crystals", chance = 2.5 }, -- ASSUMED(15.40): the chance
		{ "bonebreaker", chance = 0.4 },
		{ "dreaded cleaver", chance = 0.4 },
		{ "werewolf amulet", chance = 0.4 },
		{ "traditional sai", chance = 0.25 },
		{ "silver token", chance = 0.25 },
		{ "wolf backpack", chance = 0.1 },
		{ "werewolf fangs", chance = 100 },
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
