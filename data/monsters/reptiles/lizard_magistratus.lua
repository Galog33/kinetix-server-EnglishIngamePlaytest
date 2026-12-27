monster("Lizard Magistratus", {
	health = 6250, experience = 2000, speed = 128,
	outfit = { look = 115 },
	corpse = 6041,
	pushes_creatures = false, prey = false,

	bestiary = {
		number = 655, class = "reptile", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Razzachai.",
	},

	prefers = { nearest = 100 },
	distance = 4,
	avoids = { "energy" },
	events = { "LizardMagistratusDeath" },

	says = { "Shhhhhhhh.", "I can't work wizh zuch dizturbancez!" },

	loot = {
		{ "small ruby", chance = 8.97, count = 5 },
		{ "gold coin", chance = 77.23, count = 50 },
		{ "platinum coin", chance = 13.4, count = 19 },
		{ "lizard leather", chance = 0.22 },
		{ "lizard scale", chance = 0.45 },
		{ "strong mana potion", chance = 6.28 },
		{ "great mana potion", chance = 4.48 },
	},

	resists = { earth = 100, fire = 85 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 60 } },
		{ "lizard magistratus curse", chance = 10, range = 5 },
	},

	armor = 25, defense = 15, mitigation = 1.18,
	defenses = {
		{ heals = { 200, 250 }, chance = 50, effect = "blue magic" },
	},
})
