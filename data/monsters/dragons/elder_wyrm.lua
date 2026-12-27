monster("Elder Wyrm", {
	health = 2700, experience = 2500, speed = 140,
	outfit = { look = 561 },
	corpse = 18966,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 963, class = "dragon", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Drefia Wyrm Lair, Vandura Wyrm Cave, Oramond Factory Raids (west), Warzone 4.",
	},

	retarget = { every = 4, chance = 15 },
	flees_below = 250, steady = 80,

	shouts = { "GRROARR", "GRRR" },

	loot = {
		{ "gold coin", count = 161 },
		{ "platinum coin", chance = 52.38, count = 3 },
		{ "wyrm scale", chance = 33.33 },
		{ "dragon ham", chance = 23.81, count = 2 },
		{ "strong health potion", chance = 23.81 },
		{ "strong mana potion", chance = 19.05 },
		{ "crossbow", chance = 14.29 },
		{ "small diamond", chance = 4.76 },
		{ "soul orb", chance = 4.76 },
		{ "wand of draconia", chance = 1.51 },
		{ "power bolt", chance = 1.03, count = 10 },
		{ "wand of starstorm", chance = 0.83 },
		{ "lightning pendant", chance = 0.75 },
		{ "lightning legs", chance = 0.6 },
		{ "legs of wisdom", chance = 0.6 },
		{ "lightning robe", chance = 0.29 },
		{ "dragonbone staff", chance = 0.24 },
		{ "composite hornbow", chance = 0.22 },
		{ "shadow sceptre", chance = 0.17 },
		{ "lightning boots", chance = 0.15 },
		{ "shockwave amulet", chance = 0.12 },
	},

	resists = { energy = 100, earth = 75, fire = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 360 } },
		{ element = "energy", damage = { 90, 150 }, chance = 15, radius = 4, effect = "teleport", aim = "target" },
		{ element = "energy", damage = { 140, 250 }, chance = 20, radius = 5, effect = "purple energy" },
		{ element = "physical", damage = { 0, 180 }, chance = 10, length = 8, spread = 3, effect = "blocked hit" },
		{ "elder wyrm wave", damage = { 200, 300 }, chance = 10 },
	},

	armor = 48, defense = 45, mitigation = 1.35,
	defenses = {
		{ heals = { 100, 150 }, chance = 15, effect = "blue magic" },
	},
})
