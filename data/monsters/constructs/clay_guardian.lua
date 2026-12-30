monster("Clay Guardian", {
	health = 625, experience = 400, speed = 115,
	outfit = { look = 333 },
	race = "undead",
	corpse = 12837,

	bestiary = {
		number = 706, class = "construct", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Horestis Tomb, Middle Spike, Medusa Tower.",
	},

	steady = 60,
	avoids = { "fire", "energy" },

	loot = {
		{ "small stone", chance = 10, count = 10 },
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 63 },
		{ "blank rune", chance = 25 },
		{ "earth arrow", chance = 5.555, count = 8 },
		{ "small topaz", chance = 0.32 },
		{ "lump of earth", chance = 25 },
		{ "clay lump", chance = 1.1 },
	},

	resists = { physical = 25, energy = 30, earth = 100, ice = 20, death = 40 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 125 } },
		{ element = "earth", damage = { 30, 150 }, chance = 20, range = 7, effect = "green rings", missile = "small earth" },
		{ element = "earth", damage = { 20, 30 }, chance = 50, radius = 3, effect = "poff" },
	},

	armor = 42, defense = 25, mitigation = 1.09,
	defenses = {
		{ heals = { 40, 130 }, chance = 10, effect = "blue magic" },
	},
})
