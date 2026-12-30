monster("Elder Mummy", {
	health = 850, experience = 560, speed = 85,
	outfit = { look = 65 },
	race = "undead",
	corpse = 6004,
	pushes_creatures = false, prey = false,

	bestiary = {
		number = 711, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Horestis Tomb.",
	},

	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },
	avoids = { "fire", "energy" },

	says = { "Thisss place isss oursss!", "Live isss futile!", "For the glory of the pharao!" },

	loot = {
		{ "gold coin", chance = 87, count = 160 },
		{ "worm", chance = 20, count = 3 },
		{ "flask of embalming fluid", chance = 12.6 },
		{ "scarab coin", chance = 10, count = 3 },
		{ "gauze bandage", chance = 10 },
		{ 3046, chance = 6 }, -- magic light wand
		{ "strange talisman", chance = 4.5 },
		{ "silver brooch", chance = 4 },
		{ 12483, chance = 2.4 }, -- pharaoh banner
		{ 3007, chance = 1.65 }, -- crystal ring
		{ "black pearl", chance = 1.34 },
		{ "poison dagger", chance = 0.38 },
		{ "stone skin amulet", chance = 0.0368 },
		{ "mini mummy", chance = 0.006 }, -- ASSUMED(15.40): the chance
	},

	resists = { earth = 100, ice = 20, holy = -25, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 120 }, over_time = { condition = "poison", total = 3, every = 4 } },
		{ element = "death", damage = { 0, 130 }, chance = 20, range = 1, effect = "death area" },
		{ slows = { by = 0.3, lasts = 15 }, chance = 15, range = 7, effect = "red magic" },
	},

	armor = 35, defense = 30, mitigation = 1.05,
})
