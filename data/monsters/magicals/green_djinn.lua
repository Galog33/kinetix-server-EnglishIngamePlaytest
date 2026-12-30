monster("Green Djinn", {
	health = 330, experience = 215, speed = 110,
	outfit = { look = 51 },
	corpse = 6016,
	pushes_creatures = false,

	bestiary = {
		number = 51, class = "magical", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Mal'ouquah, Oasis Tomb, under the Ankrahmun Library Tomb, Serpentine Tower last floor behind the Magic Walls, Deeper Banuta, Goroma underground, Magician Quarter.",
	},

	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },
	side = "efreet", fights = { "player", "marid" },

	says = {
		"I grant you a deathwish!",
		"Muahahahahaha",
		"I wish you a merry trip to hell!",
		"Good wishes are for fairytales",
	},

	loot = {
		{ "gold coin", chance = 51, count = 45 },
		{ "gold coin", chance = 41, count = 70 },
		{ 3607, chance = 23.5 }, -- cheese
		{ "royal spear", chance = 4.87, count = 2 },
		{ "small emerald", chance = 2.96, count = 4 },
		{ 2831, chance = 2.28 }, -- book
		{ "dirty turban", chance = 2.21 },
		{ "green piece of cloth", chance = 2 },
		{ "grave flower", chance = 1 },
		{ "small oil lamp", chance = 0.817 },
		{ "mana potion", chance = 0.49 },
		{ "mystic turban", chance = 0.14 },
	},

	resists = { physical = 20, energy = 50, fire = 80, ice = -10, holy = -13, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 110 } },
		{ element = "fire", damage = { 45, 80 }, chance = 15, range = 7, missile = "fire" },
		{ element = "death", damage = { 50, 105 }, chance = 10, range = 7, radius = 1, effect = "small clouds", missile = "sudden death", aim = "target" },
		{ drunk = 5, chance = 10, range = 7, missile = "energy" },
		{ becomes = { monster = "rat", lasts = 4 }, chance = 1, range = 7, effect = "blue magic" },
		{ "djinn electrify", chance = 15, range = 5 },
		{ "djinn cancel invisibility", chance = 10 },
	},

	armor = 20, defense = 15, mitigation = 1.22,
})
