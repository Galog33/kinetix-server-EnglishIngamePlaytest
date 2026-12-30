monster("Guardian of Tales", {
	health = 15000, experience = 10600, speed = 210,
	outfit = { look = 1063, head = 92, body = 52, feet = 79, addons = 3 },
	race = "ink",
	corpse = 28770,

	bestiary = {
		number = 1659, class = "inkborn", kills = { 100, 1000, 2500 }, points = 50, stars = 4, occurrence = "uncommon",
		places = "Secret Library (fire section).",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "energy", "poison" },

	says = { "Once upon a time... YOU DIED!", "Let me tell you a story where YOU are the protagonist!" },

	loot = {
		{ "platinum coin", chance = 85.7, count = 32 },
		{ "small diamond", chance = 57.3, count = 5 },
		{ "book page", chance = 44.6, count = 5 },
		{ "glowing rune", chance = 38.8, count = 8 },
		{ "burnt scroll", chance = 37.2 },
		{ "soul orb", chance = 9.24 },
		{ "wand of inferno", chance = 8.72 },
		{ "spellbook of warding", chance = 5.03 },
		{ "piece of hellfire armor", chance = 4.57 },
		{ "fire axe", chance = 4.05 },
		{ "fire sword", chance = 1.35 },
		{ "magma legs", chance = 1.06 },
		{ "magma coat", chance = 0.983 },
		{ 12600, chance = 0.281, count = 5 }, -- coal
	},

	resists = { fire = 100, ice = -12, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 200, 550 } },
		{ element = "energy", damage = { 200, 605 }, chance = 13, radius = 3, effect = "energy area" },
		{ element = "life drain", damage = { 375, 500 }, chance = 10, length = 5, effect = "red magic" },
		{ element = "fire", damage = { 400, 775 }, chance = 12, radius = 3, effect = "burning" },
	},

	armor = 77, defense = 40, mitigation = 3.08,
})
