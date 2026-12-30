monster("Memory of a Vampire", {
	health = 3650, experience = 1550, speed = 119,
	outfit = { look = 68 },
	corpse = 6006,

	prefers = { nearest = 70, weakest = 30 },
	flees_below = 30,

	loot = {
		{ "gold coin", chance = 90.23, count = 60 },
		{ "platinum coin", chance = 49.3 },
		{ "ice rapier", chance = 8 },
		{ "grave flower", chance = 1.91 },
		{ "black pearl", chance = 1.8 },
		{ "katana", chance = 1.56 },
		{ "special fx box", chance = 1.5 },
		{ "strong health potion", chance = 1.5 },
		{ "spike sword", chance = 1 },
		{ "bottle of champagne", chance = 0.889 },
		{ "strange helmet", chance = 0.42 },
		{ "emerald bangle", chance = 0.23 },
		{ "vampire shield", chance = 0.23 },
		{ "bronze amulet", chance = 0.22 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 150 } },
		{ element = "life drain", damage = { 50, 100 }, chance = 20, range = 1, effect = "small clouds" },
		{ slows = { by = 0.4, lasts = 60 }, chance = 15, range = 1, effect = "red magic" },
	},

	armor = 30, defense = 30, mitigation = 1.91,
	defenses = {
		{ becomes = { monster = "bat", lasts = 5 }, every = 4, chance = 10, effect = "groundshaker" },
		{ hastens = { by = 0.3, lasts = 3 }, chance = 15, effect = "red magic" },
		{ heals = { 15, 25 }, chance = 15 },
	},
})
