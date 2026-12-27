monster("The Hag", {
	description = "The Hag",
	health = 935, experience = 510, speed = 102,
	outfit = { look = 264, head = 19, body = 20, legs = 59, feet = 2 },
	corpse = 7349,
	pushes_creatures = false,

	retarget = false,
	distance = 5, steady = 95,
	avoids = { "fire", "energy", "poison" },

	says = {
		"If you think I am too old to fight then you're wrong.",
		"I've forgotten more things than you have ever learned!",
		"Let me teach you a few things youngster!",
		"I'll teach you respect for the old!",
	},

	resists = { energy = 10, fire = 30, ice = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ drunk = 15, every = 3, chance = 35, range = 5, radius = 1, aim = "target" },
		{ slows = { by = 0.4, lasts = 12 }, every = 4, chance = 55, range = 5, radius = 1, effect = "red magic", aim = "target" },
	},

	armor = 24, defense = 25,
	defenses = {
		{ heals = { 95, 155 }, chance = 35, effect = "blue magic" },
		{ invisible = 10, every = 3, chance = 50, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "Ghost", chance = 26, most = 1 },
		{ "Crypt Shambler", chance = 26, most = 1 },
	},
})
