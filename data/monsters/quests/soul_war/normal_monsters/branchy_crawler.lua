monster("Branchy Crawler", {
	health = 27000, experience = 17324, speed = 235,
	outfit = { look = 1297 },
	corpse = 33809,
	pushes_creatures = false,

	bestiary = {
		number = 1931, class = "plant", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Rotten Wasteland.",
	},

	retarget = false,
	flees_below = 10,

	says = { "Bones are just sticks. They break easily.", "Decay!", "I'll make you crawl, too!" },

	loot = {
		{ "crystal coin", chance = 74.5 },
		{ "ultimate health potion", chance = 12, count = 8 },
		{ "gold ingot", chance = 11.8 },
		{ "roots", chance = 7.64 },
		{ "blue gem", chance = 1.9 },
		{ "terra legs", chance = 1.87 },
		{ "crawler's essence", chance = 1.45 },
		{ "green gem", chance = 0.8 },
		{ "hammer of wrath", chance = 0.76 },
		{ "violet gem", chance = 0.65 },
		{ "crystal crossbow", chance = 0.63 },
		{ "nightmare blade", chance = 0.54 },
		{ "twiceslicer", chance = 0.42 },
		{ "crystalline sword", chance = 0.39 },
		{ "ruthless axe", chance = 0.33 },
		{ "bag you desire", chance = 0.0018 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = -5, earth = 50, fire = -9, holy = 40, death = -15 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 950 } },
		{ element = "earth", damage = { 1100, 1300 }, chance = 15, range = 7, effect = "green rings", missile = "piercing bolt" },
		{ element = "earth", damage = { 1000, 1280 }, chance = 22, radius = 4, effect = "small plants", aim = "target" },
		{ element = "holy", damage = { 1100, 1250 }, chance = 22, radius = 4, effect = "holy" },
		{ element = "holy", damage = { 1100, 1400 }, chance = 15, range = 7, effect = "holy area", missile = "small holy" },
		{ "root", chance = 1 },
	},

	armor = 100, defense = 100, mitigation = 4.39,
})
