monster("Cliff Strider", {
	health = 9400, experience = 7100, speed = 123,
	outfit = { look = 497 },
	race = "undead",
	corpse = 16075,
	pushes_creatures = false, prey = false,

	bestiary = {
		number = 889, class = "elemental", kills = { 100, 1000, 2500 }, points = 50, stars = 4, occurrence = "uncommon",
		places = "Warzone 3.",
	},

	steady = 80,
	avoids = { "fire", "poison" },

	says = { "Knorrrr" },

	loot = {
		{ "white pearl", chance = 9.63, count = 3 },
		{ "black pearl", chance = 9.09 },
		{ "gold coin", count = 100 },
		{ "gold coin", count = 95 },
		{ "platinum coin", count = 10 },
		{ 3039, chance = 6.11 }, -- red gem
		{ "blue gem", chance = 0.83 },
		{ "giant sword", chance = 0.62 },
		{ "hammer of wrath", chance = 0.07 },
		{ "knight legs", chance = 0.83 },
		{ "crown armor", chance = 0.31 },
		{ "crusader helmet", chance = 0.41 },
		{ "steel boots", chance = 0.1 },
		{ "iron ore", chance = 14.49 },
		{ "magic sulphur", chance = 1.45 },
		{ "soul orb", chance = 17.08 },
		{ "sapphire hammer", chance = 1.35 },
		{ "spiked squelcher", chance = 1.04 },
		{ "great mana potion", chance = 30.95, count = 4 },
		{ "ultimate health potion", chance = 25.26, count = 2 },
		{ "crystal of balance", chance = 2.69 },
		{ "crystal of power", chance = 0.72 },
		{ "shiny stone", chance = 11.28 },
		{ "wand of defiance", chance = 2 },
		{ "glacial rod", chance = 1.24 },
		{ "blue crystal shard", chance = 6.52 },
		{ "blue crystal splinter", chance = 7.97, count = 2 },
		{ "cyan crystal fragment", chance = 8.07 },
		{ "pulverized ore", chance = 15.11 },
		{ "cliff strider claw", chance = 15.63 },
		{ "vein of ore", chance = 18, count = 2 },
		{ "prismatic bolt", chance = 9.09, count = 8 },
		{ "crystalline sword", chance = 0.62 },
		{ "crystal crossbow", chance = 0.83 },
	},

	resists = { physical = 10, energy = 5, earth = 100, fire = 20, ice = 20, death = 35 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 499 } },
		{ element = "physical", damage = { 0, 800 }, chance = 20, radius = 4, effect = "stones", missile = "large rock", aim = "target" },
		{ "cliff strider skill reducer", chance = 10 },
		{ "cliff strider electrify", chance = 15, range = 1 },
		{ element = "physical", damage = { 0, 1000 }, chance = 10, length = 6, effect = "groundshaker" },
		{ element = "mana drain", damage = { 100, 300 }, chance = 10, radius = 4, effect = "yellow energy" },
	},

	armor = 89, defense = 55, mitigation = 2.6,
})
