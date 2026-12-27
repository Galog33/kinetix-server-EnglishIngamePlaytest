monster("Orewalker", {
	health = 7200, experience = 5900, speed = 190,
	outfit = { look = 490 },
	race = "undead",
	corpse = 15911,

	bestiary = {
		number = 883, class = "construct", kills = { 100, 1000, 2500 }, points = 50, stars = 4, occurrence = "uncommon",
		places = "Warzone 3.",
	},

	prefers = { nearest = 80, random = 20 },
	steady = 80,
	avoids = { "fire", "energy" },

	shouts = { "CLONK!" },

	loot = {
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 98 },
		{ "platinum coin", count = 10 },
		{ "yellow gem", chance = 1.03 },
		{ 3097, chance = 4.66 }, -- dwarven ring
		{ "knight legs", chance = 1.91 },
		{ "crown armor", chance = 0.37 },
		{ "crown helmet", chance = 0.89 },
		{ "iron ore", chance = 15 },
		{ "magic sulphur", chance = 3 },
		{ "titan axe", chance = 2.6 },
		{ "glorious axe", chance = 1.87 },
		{ "strong health potion", chance = 15.6, count = 2 },
		{ "strong mana potion", chance = 14, count = 2 },
		{ "great mana potion", chance = 14, count = 2 },
		{ "mana potion", chance = 14, count = 4 },
		{ "ultimate health potion", chance = 9.5, count = 2 },
		{ "crystalline armor", chance = 0.56 },
		{ "small topaz", chance = 16.5, count = 3 },
		{ "shiny stone", chance = 13.7 },
		{ "sulphurous stone", chance = 20.7 },
		{ "wand of defiance", chance = 1.3 },
		{ "green crystal shard", chance = 8 },
		{ "blue crystal splinter", chance = 16, count = 2 },
		{ "cyan crystal fragment", chance = 13 },
		{ "pulverized ore", chance = 20.5 },
		{ "vein of ore", chance = 15 },
		{ "prismatic bolt", chance = 15.5, count = 5 },
		{ "crystal crossbow", chance = 0.3 },
	},

	resists = { physical = 25, energy = -5, earth = 100, fire = 65, ice = 5, death = 25 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ "orewalker wave", damage = { 296, 700 }, chance = 15 },
		{ element = "physical", damage = { 0, 1500 }, chance = 10, length = 6, spread = 3, effect = "groundshaker" },
		-- poison
		{ over_time = { condition = "poison", total = { 800, 1080 }, every = 2 }, chance = 10, radius = 3, effect = "small plants", missile = "small earth", aim = "target" },
		{ slows = { by = 0.8, lasts = 20 }, chance = 15, radius = 2, effect = "red magic" },
	},

	armor = 79, defense = 45, mitigation = 2.31,
})
