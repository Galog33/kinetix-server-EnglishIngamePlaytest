monster("Vampire", {
	health = 475, experience = 305, speed = 119,
	outfit = { look = 68 },
	corpse = 6006,
	illusionable = true,

	bestiary = {
		number = 68, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Drefia, Ghost Ship between Venore and Darashia, some Ankrahmun Tombs, Lich Hell, Serpentine Tower (unreachable), Ghostlands (unreachable). House between Plains of Havoc and Dark Cathedral, Hellgate (only during Zevelon Duskbringer raid), Edron Undead Cave, Vengoth Castle (and mountains before door), Edron Vampire Crypt.",
	},

	prefers = { nearest = 70, weakest = 30 },
	flees_below = 30,
	avoids = { "fire", "energy" },

	says = { "Let me kiss your neck", "I smell warm blood!", "I call you, my bats! Come!" },
	shouts = { "BLOOD!" },

	loot = {
		{ "gold coin", chance = 90.23, count = 60 },
		{ "vampire teeth", chance = 7.6 },
		{ "blood preservation", chance = 5.1 },
		{ "grave flower", chance = 1.91 },
		{ "black pearl", chance = 1.8 },
		{ "katana", chance = 1.56 },
		{ "strong health potion", chance = 1.5 },
		{ 3114, chance = 1 }, -- skull
		{ "spike sword", chance = 1 },
		{ "ice rapier", chance = 0.42 },
		{ "strange helmet", chance = 0.42 },
		{ "emerald bangle", chance = 0.23 },
		{ "vampire shield", chance = 0.23 },
		{ "bronze amulet", chance = 0.22 },
		{ "stone skin amulet", chance = 0.0557 },
	},

	resists = { physical = 25, earth = 100, fire = -10, ["life drain"] = 100, drown = 100, holy = -25, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 150 } },
		{ element = "life drain", damage = { 50, 200 }, chance = 20, range = 1, effect = "small clouds" },
		{ slows = { by = 0.4, lasts = 60 }, chance = 15, range = 1, effect = "red magic" },
	},

	armor = 28, defense = 30, mitigation = 1.65,
	defenses = {
		{ becomes = { monster = "bat", lasts = 5 }, every = 4, chance = 10, effect = "groundshaker" },
		{ hastens = { by = 0.3, lasts = 3 }, chance = 15, effect = "red magic" },
		{ heals = { 15, 25 }, chance = 15 },
	},
})
