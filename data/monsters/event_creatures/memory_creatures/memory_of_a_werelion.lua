monster("Memory of a Werelion", {
	health = 3880, experience = 1800, speed = 105,
	outfit = { look = 1301, head = 58, body = 2, legs = 94, addons = 3 },
	corpse = 33825,

	retarget = { every = 2, chance = 20 },
	prefers = {},
	flees_below = 5,

	loot = {
		{ "gold coin", count = 99 },
		{ "meat", chance = 5, count = 2 },
		{ "great spirit potion", count = 2 },
		{ "onyx chip", chance = 1.5 },
		{ "small diamond", chance = 1.5, count = 2 },
		{ "special fx box", chance = 1.5 },
		{ "small enchanted ruby", chance = 5, count = 2 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ "werelion wave", damage = { 50, 150 }, chance = 20 },
		{ element = "holy", damage = { 50, 150 }, chance = 10, range = 3, effect = "holy area" },
		{ element = "holy", damage = { 50, 100 }, chance = 10, range = 3, missile = "holy" },
	},

	armor = 40, defense = 40, mitigation = 1.4,
	defenses = {
		{ heals = { 100, 150 }, chance = 20, effect = "blue magic" },
	},
})
