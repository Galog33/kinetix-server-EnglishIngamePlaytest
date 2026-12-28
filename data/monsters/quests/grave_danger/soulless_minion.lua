monster("Soulless Minion", {
	health = 2000, experience = 0, speed = 110,
	outfit = { look = 68 },
	corpse = 6006,

	prefers = { nearest = 100 },
	flees_below = 30,

	resists = { earth = 100, fire = -10, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ element = "life drain", damage = { 50, 350 }, chance = 20, range = 1, effect = "red magic" },
	},

	armor = 30, defense = 30,
	defenses = {
		{ becomes = { monster = "bat", lasts = 5 }, every = 4, chance = 10, effect = "groundshaker" },
		{ heals = { 0, 545 }, chance = 35, radius = 3, effect = "blue magic" },
	},
})
