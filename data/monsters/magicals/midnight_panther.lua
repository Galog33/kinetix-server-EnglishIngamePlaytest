monster("Midnight Panther", {
	health = 1200, experience = 900, speed = 290,
	outfit = { look = 385 },
	corpse = 12340,
	prey = false,

	bestiary = {
		number = 698, class = "magical", kills = { 2, 3, 5 }, points = 50, stars = 3, occurrence = "very rare",
		places = "Tiquanda.",
	},

	prefers = { nearest = 100 },
	steady = 80,

	says = { "Groooooooar", "Groarrrrrrrr", "Purrrrrrr" },
	shouts = { "MEOW" },

	loot = {
		{ "gold coin", count = 57 },
		{ "panther paw" },
		{ "meat", chance = 25, count = 4 },
		{ 3052, chance = 12.5 }, -- life ring
		{ "panther head", chance = 12.5 },
		{ "strong health potion", chance = 2.7 },
		{ "sabretooth", chance = 2.7 },
	},

	resists = { energy = 100, fire = 20, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 90 }, every = 1.5 },
		{ element = "energy", damage = { 75, 215 }, chance = 15, range = 7, effect = "energy area", missile = "energy" },
	},

	armor = 30, defense = 30, mitigation = 1.56,
	defenses = {
		{ hastens = { by = 0.37, lasts = 5 }, chance = 15, effect = "red magic" },
		{ heals = { 50, 125 }, chance = 15, effect = "blue magic" },
		{ invisible = 10, chance = 15, effect = "blue magic" },
	},
})
