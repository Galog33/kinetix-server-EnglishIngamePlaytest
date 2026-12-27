monster("Energuardian of Tales", {
	health = 14000, experience = 11361, speed = 210,
	outfit = { look = 1063, head = 86, body = 85, legs = 82, feet = 93, addons = 3 },
	race = "undead",
	corpse = 28873,

	bestiary = {
		number = 1666, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "The Secret Library (energy section).",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "fire", "poison" },

	says = { "Die, enervating mortal!", "Let the energy flow!" },

	loot = {
		{ 28569, chance = 10, count = 5 }, -- book page
		{ 28570, chance = 10, count = 5 }, -- glowing rune
		{ "small amethyst", chance = 10, count = 5 },
		{ "flash arrow", chance = 10, count = 5 },
		{ "lightning legs", chance = 0.25 },
		{ "spellbook of warding", chance = 0.35 },
		{ "ultimate health potion", chance = 10, count = 5 },
		{ "ultimate mana potion", chance = 10, count = 5 },
		{ "wand of starstorm", chance = 0.3 },
	},

	resists = { energy = 100, earth = -12 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 10, 550 } },
		{ element = "energy", damage = { 100, 555 }, every = 1, chance = 13, radius = 3, effect = "energy area" },
	},

	armor = 77, defense = 40, mitigation = 1.94,
})
