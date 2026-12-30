monster("Blue Djinn", {
	health = 330, experience = 215, speed = 110,
	outfit = { look = 80 },
	corpse = 6020,
	pushes_creatures = false,

	bestiary = {
		number = 80, class = "magical", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Kha'zeel, Magician Quarter, Forgotten Tomb.",
	},

	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },
	side = "marid", fights = { "player", "efreet" },

	says = {
		"Simsalabim",
		"Wishes can come true.",
		"Feel the power of my magic, tiny mortal!",
		"Be careful what you wish for.",
	},

	loot = {
		{ 2829, chance = 2.35 }, -- book
		{ "small oil lamp", chance = 0.69 },
		{ "small sapphire", chance = 2.56, count = 4 },
		{ "gold coin", chance = 60, count = 70 },
		{ "gold coin", chance = 70, count = 45 },
		{ "mystic turban", chance = 0.07 },
		{ 3595, chance = 23.48 }, -- carrot
		{ "blue rose", chance = 0.44 },
		{ "blue piece of cloth", chance = 1.92 },
		{ "royal spear", chance = 4.5, count = 2 },
		{ "mana potion", chance = 0.86 },
		{ "dirty turban", chance = 1.89 },
	},

	resists = { energy = 50, fire = 80, ice = -10, holy = 20, death = -13 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 110 } },
		{ element = "fire", damage = { 45, 80 }, chance = 15, range = 7, missile = "fire" },
		{ element = "death", damage = { 60, 105 }, chance = 10, range = 7, radius = 1, effect = "small clouds", missile = "sudden death", aim = "target" },
		{ drunk = 5, chance = 10, range = 7, missile = "energy" },
		{ becomes = { monster = "rabbit", lasts = 4 }, chance = 1, range = 7, effect = "blue magic" },
		{ "djinn electrify", chance = 15, range = 5 },
		{ "djinn cancel invisibility", chance = 10 },
	},

	armor = 20, defense = 15, mitigation = 1.22,
})
