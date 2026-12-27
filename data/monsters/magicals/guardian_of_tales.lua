monster("Guardian of Tales", {
	health = 15000, experience = 10600, speed = 210,
	outfit = { look = 1063, head = 92, body = 52, feet = 79, addons = 3 },
	race = "ink",
	corpse = 28770,

	bestiary = {
		number = 1659, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4, occurrence = "uncommon",
		places = "Secret Library (fire section).",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "energy", "poison" },

	loot = {
		{ "platinum coin", chance = 10, count = 10 },
		{ "book page", chance = 10, count = 5 },
		{ "burnt scroll", chance = 10, count = 5 },
		{ "glowing rune", chance = 10, count = 5 },
		{ "small diamond", chance = 10, count = 5 },
		{ "fire axe", chance = 0.25 },
		{ "soul orb", chance = 0.26, count = 5 },
		{ "spellbook of warding", chance = 0.25 },
		{ "wand of inferno", chance = 0.25 },
		{ "fire sword", chance = 0.25 },
		{ "magma coat", chance = 0.35 },
		{ "magma legs", chance = 0.25 },
		{ "piece of hellfire armor", chance = 0.5, count = 5 },
		{ 12600, chance = 10, count = 5 }, -- coal
	},

	resists = { fire = 100, ice = -12, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 200, 550 } },
		{ element = "energy", damage = { 200, 605 }, chance = 13, radius = 3, effect = "energy area" },
		{ element = "life drain", damage = { 375, 500 }, chance = 10, length = 5, effect = "red magic" },
		{ element = "fire", damage = { 400, 775 }, chance = 12, radius = 3, effect = "burning" },
	},

	armor = 77, defense = 40, mitigation = 1.94,
})
