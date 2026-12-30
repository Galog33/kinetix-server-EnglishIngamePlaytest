monster("Wyrm", {
	health = 1825, experience = 1550, speed = 140,
	outfit = { look = 291 },
	corpse = 8113,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 461, class = "dragon", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Drefia Wyrm Lair (after the Medusa Shield Quest room), Darashia Wyrm Hills, Arena and Zoo Quarter,  beneath Fenrock, Deeper Razachai, Lower Spike, Vandura Wyrm Cave and Vandura Mountain in Liberty Bay.",
	},

	flees_below = 185, steady = 80,

	shouts = { "GRROARR", "GRRR" },

	loot = {
		{ "gold coin", chance = 95.73, count = 192 },
		{ "dragon ham", chance = 43.13, count = 3 },
		{ "strong health potion", chance = 19.91 },
		{ "wyrm scale", chance = 17.54 },
		{ "strong mana potion", chance = 15.17 },
		{ 3449, chance = 7.97, count = 10 }, -- burst arrow
		{ "crossbow", chance = 5.69 },
		{ "focus cape", chance = 1.23 },
		{ "wand of draconia", chance = 1.02 },
		{ "small diamond", chance = 0.912, count = 3 },
		{ "lightning pendant", chance = 0.734 },
		{ "wand of starstorm", chance = 0.446 },
		{ "hibiscus dress", chance = 0.312 },
		{ "composite hornbow", chance = 0.103 },
		{ "dragonbone staff", chance = 0.0976 },
		{ "shockwave amulet", chance = 0.0862 },
	},

	resists = { energy = 100, earth = 75, fire = 20, ["life drain"] = 100, ice = -5, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 235 } },
		{ element = "energy", damage = { 100, 220 }, chance = 15, radius = 3, effect = "yellow energy" },
		{ "wyrm wave", damage = { 130, 200 }, chance = 40 },
		{ element = "energy", damage = { 100, 125 }, chance = 20, range = 7, effect = "energy hit", missile = "energy" },
		{ element = "life drain", damage = { 98, 145 }, chance = 10, length = 4, spread = 3, effect = "poff" },
	},

	armor = 34, defense = 35, mitigation = 1.31,
	defenses = {
		{ heals = { 100, 150 }, chance = 15, effect = "blue magic" },
		{ chance = 10, radius = 1, effect = "yellow sound" },
	},
})
