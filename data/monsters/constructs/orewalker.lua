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
		{ "platinum coin", count = 10 },
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 98 },
		{ "sulphurous stone", chance = 20.7 },
		{ "pulverized ore", chance = 20.5 },
		{ "small topaz", chance = 16.5, count = 3 },
		{ "blue crystal splinter", chance = 16, count = 2 },
		{ "strong health potion", chance = 15.6, count = 2 },
		{ "prismatic bolt", chance = 15.5, count = 5 },
		{ "iron ore", chance = 15 },
		{ "vein of ore", chance = 15 },
		{ "strong mana potion", chance = 14, count = 2 },
		{ "great mana potion", chance = 14, count = 2 },
		{ "mana potion", chance = 14, count = 4 },
		{ "shiny stone", chance = 13.7 },
		{ "cyan crystal fragment", chance = 13 },
		{ "ultimate health potion", chance = 9.5, count = 2 },
		{ "green crystal shard", chance = 8 },
		{ 3097, chance = 4.66 }, -- dwarven ring
		{ "magic sulphur", chance = 3 },
		{ "glorious axe", chance = 2.88 },
		{ "titan axe", chance = 2.6 },
		{ "knight legs", chance = 1.91 },
		{ "wand of defiance", chance = 1.3 },
		{ "yellow gem", chance = 1.03 },
		{ "crown helmet", chance = 0.89 },
		{ "crystalline armor", chance = 0.56 },
		{ "crown armor", chance = 0.37 },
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

	armor = 79, defense = 45, mitigation = 3.68,
})
