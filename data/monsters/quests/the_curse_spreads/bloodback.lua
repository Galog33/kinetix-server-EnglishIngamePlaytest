monster("Bloodback", {
	description = "Bloodback",
	health = 5200, experience = 4000, speed = 125,
	outfit = { look = 1039 },
	corpse = 27718,
	reward_boss = true,

	boss = { number = 1560, rank = "archfoe" },

	avoids = { "fire" },

	says = { "You will DIE!" },

	-- TibiaWiki, from two bodies only.
	loot = {
		{ "gold coin", chance = 100, count = 100 },
		{ "platinum coin", chance = 100, count = 6 },
		{ "great health potion", chance = 50 },
		{ "red crystal fragment", chance = 15, count = 2 }, -- ASSUMED(15.40): the chance
		{ "small enchanted ruby", chance = 50, count = 2 },
		{ "furry club", chance = 15 }, -- ASSUMED(15.40): the chance
		{ 3039, chance = 50 }, -- red gem
		{ "spiked squelcher", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "stone skin amulet", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "wereboar hooves", chance = 100 },
		{ "wereboar loincloth", chance = 100 },
		{ "wereboar tusks", chance = 100 },
		{ "berserk potion", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "ultimate health potion", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "moonlight crystals", chance = 2.5 }, -- ASSUMED(15.40): the chance
		{ "werewolf amulet", chance = 0.4 }, -- ASSUMED(15.40): the chance
		{ "dreaded cleaver", chance = 0.4 },
		{ "fur armor", chance = 0.4 },
		{ "fur boots", chance = 0.4 },
		{ 22102, chance = 0.25 }, -- wereboar trophy
		{ "silver token", chance = 0.25 },
		{ "wolf backpack", chance = 0.1 },
	},

	resists = { energy = 15, earth = 40, fire = -5, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 290 } },
		{ element = "physical", damage = { 100, 420 }, every = 1, chance = 20, range = 7 },
		{ slows = { by = 0.6, lasts = 20 }, chance = 15, range = 7, effect = "red magic" },
		{ element = "death", damage = { 100, 200 }, every = 1, chance = 14, length = 5, effect = "death area" },
	},

	armor = 40, defense = 45,
	defenses = {
		{ heals = { 150, 345 }, every = 4, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "Wereboar", chance = 20 },
	},
})
