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
	flees_below = 15,
	avoids = { "poison" },

	shouts = { "SNIFF!" },

	loot = {
		{ 5925, chance = 50.32 }, -- hardened bone
		{ 24388, chance = 50.32 }, -- rhino hide
		{ 24389, chance = 50.32 }, -- rhino horn
		{ 22186, chance = 50.32 }, -- raw meat
	},

	resists = { physical = 10, earth = 20, fire = 10, ice = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 280 } },
	},

	armor = 72, defense = 10, mitigation = 1.88,
	defenses = {
		{ heals = { 0, 250 }, chance = 15, effect = "blue magic" },
	},
})
