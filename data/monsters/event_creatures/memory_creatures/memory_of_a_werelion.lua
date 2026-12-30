monster("Memory of a Werelion", {
	health = 3880, experience = 1800, speed = 105,
	outfit = { look = 1301, head = 58, body = 2, legs = 94, addons = 3 },
	corpse = 33825,

	retarget = { every = 2, chance = 20 },
	prefers = {},
	flees_below = 5,

	loot = {
		{ "gold coin", count = 99 },
		{ "great spirit potion", count = 2, chance = 38.7 },
		{ "meat", chance = 12.7, count = 2 },
		{ "small enchanted ruby", chance = 5, count = 2 },
		{ "small diamond", chance = 4.85, count = 2 },
		{ "rainbow quartz", chance = 3.64, count = 3 },
		{ "coral brooch", chance = 2.83 },
		{ "silver brooch", chance = 2.29 },
		{ "onyx chip", chance = 1.5 },
		{ "special fx box", chance = 1.5 },
		{ "bottle of champagne", chance = 0.809 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ "werelion wave", damage = { 50, 150 }, chance = 20 },
		{ element = "holy", damage = { 50, 150 }, chance = 10, range = 3, effect = "holy area" },
		{ element = "holy", damage = { 50, 100 }, chance = 10, range = 3, missile = "holy" },
	},

	armor = 40, defense = 40, mitigation = 2.23,
	defenses = {
		{ heals = { 100, 150 }, chance = 20, effect = "blue magic" },
	},
})
