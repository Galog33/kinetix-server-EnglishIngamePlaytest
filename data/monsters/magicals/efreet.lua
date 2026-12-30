monster("Efreet", {
	health = 550, experience = 410, speed = 117,
	outfit = { look = 103 },
	corpse = 6032,
	pushes_creatures = false,

	bestiary = {
		number = 103, class = "magical", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Mal'ouquah, Deeper Banuta, Goromas Cult Cave (in the classroom), Magician Quarter.",
	},

	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },
	side = "efreet", fights = { "player", "marid" },

	says = {
		"I grant you a deathwish!",
		"I wish you a merry trip to hell!",
		"Good wishes are for fairytales",
		"Muhahahaha!",
		"Tell me your last wish!",
	},

	loot = {
		{ "gold coin", chance = 60, count = 50 },
		{ "gold coin", chance = 50, count = 75 },
		{ "royal spear", chance = 15.57, count = 3 },
		{ "strong mana potion", chance = 10.4 },
		{ "pear", chance = 9.39, count = 5 },
		{ "jewelled belt", chance = 8.54 },
		{ "small emerald", chance = 7 },
		{ "heavy machete", chance = 5 },
		{ "green piece of cloth", chance = 3 },
		{ 2647, chance = 2.2 }, -- green tapestry
		{ "noble turban", chance = 1.13 },
		{ "wand of inferno", chance = 0.39 },
		{ "magma monocle", chance = 0.36 },
		{ "green gem", chance = 0.2 },
		{ "small oil lamp", chance = 0.16 },
		{ "mystic turban", chance = 0.16 },
	},

	resists = { energy = 60, earth = 10, fire = 90, ice = -5, holy = -8, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 110 } },
		{ element = "fire", damage = { 40, 110 }, chance = 15, range = 7, missile = "fire" },
		{ element = "energy", damage = { 30, 90 }, chance = 10, radius = 3, effect = "energy hit" },
		{ element = "energy", damage = { 65, 120 }, chance = 15, range = 7, effect = "energy hit", missile = "energy" },
		{ slows = { by = 0.65, lasts = 15 }, chance = 15, range = 7, effect = "red magic" },
		{ drunk = 6, chance = 10, range = 7, missile = "energy" },
		{ becomes = { monster = "rat", lasts = 4 }, chance = 1, range = 7, effect = "blue magic" },
		{ "djinn electrify", chance = 15, range = 5 },
	},

	armor = 24, defense = 20, mitigation = 1.44,
	defenses = {
		{ heals = { 50, 80 }, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "green djinn", chance = 10 },
	},
})
