monster("Marid", {
	health = 550, experience = 410, speed = 117,
	outfit = { look = 104 },
	corpse = 6033,
	pushes_creatures = false,

	bestiary = {
		number = 104, class = "magical", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Kha'zeel, Magician Quarter, Djinn battle island through the Haunted Tomb.",
	},

	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },
	side = "marid", fights = { "player", "efreet" },

	says = {
		"Wishes can come true.",
		"Feel the power of my magic, tiny mortal!",
		"Simsalabim",
		"Be careful what you wish for.",
	},

	loot = {
		{ 2659, chance = 2.56 }, -- blue tapestry
		{ "small oil lamp", chance = 0.11 },
		{ "small sapphire", chance = 6.2 },
		{ "gold coin", chance = 60, count = 70 },
		{ "gold coin", chance = 60, count = 30 },
		{ "blue gem", chance = 0.11 },
		{ "hailstorm rod", chance = 0.77 },
		{ 2948, chance = 5 }, -- wooden flute
		{ "heavy machete", chance = 4.53 },
		{ "mystic turban", chance = 0.29 },
		{ "blueberry", chance = 65, count = 29 },
		{ "blue piece of cloth", chance = 3.75 },
		{ "royal spear", chance = 15.5, count = 3 },
		{ "strong mana potion", chance = 9.8 },
		{ "seeds", chance = 2.4 },
		{ "magma monocle", chance = 0.32 },
		{ "jewelled belt", chance = 7.88 },
		{ "noble turban", chance = 0.53 },
	},

	resists = { energy = 60, earth = 10, fire = 90, ice = -5, holy = 20, death = -8 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 90 } },
		{ element = "energy", damage = { 100, 250 }, chance = 10, range = 7, missile = "energy ball" },
		{ element = "life drain", damage = { 30, 90 }, chance = 15, range = 7, effect = "red magic" },
		{ slows = { by = 0.65, lasts = 1.5 }, chance = 15, range = 7, effect = "red magic" },
		{ drunk = 6, chance = 10, range = 7, missile = "energy" },
		{ becomes = { monster = "rabbit", lasts = 4 }, chance = 1, range = 7, effect = "blue magic" },
		{ "djinn electrify", chance = 15, range = 5 },
		{ element = "energy", damage = { 30, 90 }, chance = 15, radius = 3, effect = "energy hit" },
	},

	armor = 24, defense = 20, mitigation = 0.91,
	defenses = {
		{ heals = { 50, 80 }, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "blue djinn", chance = 10 },
	},
})
