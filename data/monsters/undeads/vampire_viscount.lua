monster("Vampire Viscount", {
	health = 1200, experience = 800, speed = 110,
	outfit = { look = 555, addons = 1 },
	corpse = 18961,

	bestiary = {
		number = 958, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Drefia, Edron Vampire Crypt.",
	},

	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },
	avoids = { "fire", "energy" },

	says = {
		"Prepare to BLEED!",
		"Don't struggle. We don't want to waste a drop of blood now, do we?",
		"Ah, refreshments have arrived!",
		"Bloody good thing you came!",
	},

	loot = {
		{ "gold coin", chance = 83, count = 50 },
		{ "strong mana potion", chance = 8.18 },
		{ "vampire teeth", chance = 7.2 },
		{ "strong health potion", chance = 7.1 },
		{ "tooth file", chance = 6.56 },
		{ "vampire's cape chain", chance = 4.46 },
		{ "small ruby", chance = 3.04, count = 2 },
		{ "blood preservation", chance = 2.91 },
		{ "black pearl", chance = 2.5 },
		{ "ice rapier", chance = 0.81 },
		{ 3039, chance = 0.54 }, -- red gem
		{ "stone skin amulet", chance = 0.276 },
		{ "red piece of cloth", chance = 0.249 },
		{ "vampire shield", chance = 0.2 },
	},

	resists = { physical = 10, earth = 100, fire = -5, ice = 10, holy = -25, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 150 } },
		{ element = "death", damage = { 50, 100 }, chance = 15, range = 6, radius = 3, effect = "death area", missile = "death", aim = "target" },
		-- bleed
		{ over_time = { condition = "bleeding", total = { 320, 560 }, every = 2 }, chance = 10, radius = 6, effect = "bats" },
	},

	armor = 42, defense = 35, mitigation = 1.87,
	defenses = {
		{ becomes = { monster = "Vicious Manbat", lasts = 4 }, chance = 10 },
		{ hastens = { by = 0.3, lasts = 4 }, chance = 15, effect = "red magic" },
	},
})
