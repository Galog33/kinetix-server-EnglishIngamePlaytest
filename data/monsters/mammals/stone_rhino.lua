monster("Stone Rhino", {
	health = 3000, experience = 1800, speed = 145,
	outfit = { look = 936 },
	corpse = 25082,
	pushes_creatures = false, prey = false,

	bestiary = {
		number = 1395, class = "mammal", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "Astral Shaper Ruins in two small rooms on the second floor, and to the east.",
	},

	retarget = false,
	flees_below = 50,
	avoids = { "poison" },

	shouts = { "SNIFF!" },

	loot = {
		{ 22186, chance = 17.5, count = 4 }, -- raw meat
		{ 5925, chance = 9.44 }, -- hardened bone
		{ 24388, chance = 8.87 }, -- rhino hide
		{ 24389, chance = 4.6 }, -- rhino horn
		{ "tusk shield", chance = 1.63 },
	},

	resists = { physical = 10, earth = 20, fire = 10, ice = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 280 } },
	},

	armor = 72, defense = 10, mitigation = 2.99,
	defenses = {
		{ heals = { 0, 250 }, chance = 15, effect = "blue magic" },
	},
})
