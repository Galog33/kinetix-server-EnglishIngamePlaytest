monster("Bane of Light", {
	health = 1100, experience = 750, speed = 115,
	outfit = { look = 68 },
	corpse = 6006,
	prey = false,

	bestiary = {
		number = 580, class = "undead", kills = { 2, 3, 5 }, points = 50, stars = 3, occurrence = "very rare",
		places = "Svargrond around the Lightbringers basin.",
	},

	prefers = { nearest = 100 },
	flees_below = 20,
	avoids = { "energy", "poison" },

	says = { "I will steal the light from you!", "DARKNESS!", "The light will be extinguished.", "I sense the darkness approaching." },

	loot = {
		{ "midnight shard", chance = 6.93 },
		{ "stone skin amulet", chance = 0.331 },
	},

	resists = { energy = -20, earth = 20, fire = 100, ["life drain"] = 100, drown = 100, ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 366 } },
		{ element = "death", damage = { 50, 250 }, chance = 20, range = 1, effect = "small clouds" },
		{ slows = { by = 0.4, lasts = 60 }, chance = 15, range = 1, effect = "red magic" },
	},

	armor = 38, defense = 38, mitigation = 2.31,
	defenses = {
		{ becomes = { monster = "bat", lasts = 5 }, every = 4, chance = 10, effect = "groundshaker" },
		{ hastens = { by = 0.3, lasts = 3 }, chance = 15, effect = "red magic" },
		{ heals = { 15, 25 }, chance = 15 },
	},
})
