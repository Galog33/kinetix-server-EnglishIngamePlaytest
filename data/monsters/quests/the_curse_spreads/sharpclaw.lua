monster("Sharpclaw", {
	description = "Sharpclaw",
	health = 3300, experience = 3000, speed = 125,
	outfit = { look = 1031 },
	corpse = 22067,
	reward_boss = true,

	boss = { number = 1562, rank = "archfoe" },

	avoids = { "fire", "poison" },

	says = { "Never underestimate a badger!" },

	-- TibiaWiki, from two bodies only.
	loot = {
		{ "gold coin", chance = 50, count = 100 },
		{ "platinum coin", chance = 100, count = 7 },
		{ "brown mushroom", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "onyx chip", chance = 50, count = 2 },
		{ "small enchanted amethyst", chance = 50 },
		{ "beetroot", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "great mana potion", chance = 100 },
		{ "platinum amulet", chance = 15 }, -- ASSUMED(15.40): the chance
		{ 3098, chance = 15 }, -- ring of healing. ASSUMED(15.40): the chance
		{ "troll green", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "ultimate mana potion", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "werebadger claws", chance = 100 },
		{ "werebadger skull", chance = 100 },
		{ "silver token", chance = 32 }, -- ASSUMED(15.40): the chance
		{ "moonlight crystals", chance = 2.5, count = 15 }, -- ASSUMED(15.40): the chance
		{ "werewolf amulet", chance = 0.4 }, -- ASSUMED(15.40): the chance
		{ "badger boots", chance = 0.4 },
		{ "underworld rod", chance = 0.4 },
		{ "wand of voodoo", chance = 0.4 },
		{ "wolf backpack", chance = 0.25 },
	},

	resists = { energy = 10, earth = 50, fire = -5, ice = 10, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 290 } },
		{ element = "physical", damage = { 100, 720 }, every = 1, chance = 20, range = 7, missile = "sudden death" },
		{ slows = { by = 0.6, lasts = 20 }, chance = 15, range = 7, effect = "red magic" },
		{ element = "death", damage = { 100, 700 }, every = 1, chance = 14, length = 5, effect = "death area" },
		{ becomes = { monster = "Werebadger", lasts = 2 }, every = 1, chance = 1, radius = 1, aim = "target" },
		{ "ghastly dragon curse", chance = 5, range = 1 },
	},

	armor = 40, defense = 45,
	defenses = {
		{ heals = { 150, 345 }, every = 4, chance = 15, effect = "blue magic" },
		{ invisible = 10, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "Werebadger", chance = 20 },
	},
})
