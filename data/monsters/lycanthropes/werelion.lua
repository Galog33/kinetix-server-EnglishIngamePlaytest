monster("Werelion", {
	health = 2800, experience = 2200, speed = 110,
	outfit = { look = 1301, head = 58, body = 2, legs = 94, feet = 10, addons = 3 },
	corpse = 33825,

	bestiary = {
		number = 1965, class = "lycanthrope", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Lion Sanctum.",
	},

	retarget = { every = 2, chance = 20 },
	prefers = {},
	flees_below = 5,
	avoids = { "energy" },

	loot = {
		{ "platinum coin", count = 5 },
		{ "great spirit potion", count = 2 },
		{ "small enchanted ruby", chance = 5, count = 2 },
		{ "meat", chance = 5, count = 2 },
		{ "crystal sword", chance = 5 },
		{ "lion's mane", chance = 5 },
		{ "silver brooch", chance = 1.5 },
		{ "small diamond", chance = 1.5, count = 2 },
		{ "war hammer", chance = 1.5 },
		{ "doublet", chance = 1.5 },
		{ "dark shield", chance = 1.5 },
		{ "titan axe", chance = 1.5 },
		{ "spiked squelcher", chance = 1.5 },
		{ "glorious axe", chance = 1.5 },
		{ "spirit cloak", chance = 1.5 },
		{ "onyx chip", chance = 1.5 },
		{ "coral brooch", chance = 1.5 },
		{ "ivory carving", chance = 1.5 },
		{ "rainbow quartz", chance = 1.5 },
		{ "noble axe", chance = 0.5 },
		{ "white silk flower", chance = 0.5 },
		{ "lion figurine", chance = 0.1 },
	},

	resists = { earth = 50, fire = 25, ice = -25, death = 45 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ "werelion wave", damage = { 150, 250 }, chance = 20 },
		{ element = "holy", damage = { 300, 410 }, chance = 10, range = 3, effect = "holy area" },
		{ element = "holy", damage = { 170, 350 }, chance = 10, range = 3, missile = "holy" },
	},

	armor = 38, defense = 40, mitigation = 0.91,
	defenses = {
		{ heals = { 100, 150 }, chance = 20, effect = "blue magic" },
	},
})
