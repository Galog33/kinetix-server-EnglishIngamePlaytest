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

	says = { "Roarrr!", "Intruder! You must not enter our halls!", "We overcame the curse!" },

	loot = {
		{ "platinum coin", count = 5 },
		{ "great spirit potion", count = 2, chance = 63.5 },
		{ "dark armor", chance = 25.9 },
		{ "lion's mane", chance = 16.5 },
		{ "meat", chance = 11.4 },
		{ "crystal sword", chance = 7.05 },
		{ "small enchanted ruby", chance = 5, count = 5 },
		{ "silver brooch", chance = 4.95 },
		{ "small diamond", chance = 4.56 },
		{ "ivory carving", chance = 3.85 },
		{ "war hammer", chance = 3.65 },
		{ "dark shield", chance = 3.29 },
		{ "glorious axe", chance = 3.04 },
		{ "rainbow quartz", chance = 2.71, count = 3 },
		{ "onyx chip", chance = 2.53 },
		{ "doublet", chance = 2.37 },
		{ "spirit cloak", chance = 2.29 },
		{ "moonlight crystals", chance = 1.84 },
		{ "titan axe", chance = 1.5 },
		{ "spiked squelcher", chance = 1.5 },
		{ "coral brooch", chance = 1.5 },
		{ "noble axe", chance = 0.91 },
		{ "white silk flower", chance = 0.5 },
		{ "lion figurine", chance = 0.49 },
	},

	resists = { earth = 50, fire = 25, ice = -25, death = 45 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ "werelion wave", damage = { 150, 250 }, chance = 20 },
		{ element = "holy", damage = { 300, 410 }, chance = 10, range = 3, effect = "holy area" },
		{ element = "holy", damage = { 170, 350 }, chance = 10, range = 3, missile = "holy" },
	},

	armor = 38, defense = 40, mitigation = 1.44,
	defenses = {
		{ heals = { 100, 150 }, chance = 20, effect = "blue magic" },
	},
})
