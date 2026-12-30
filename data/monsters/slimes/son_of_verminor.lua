monster("Son of Verminor", {
	health = 8500, experience = 5900, speed = 120,
	outfit = { look = 19 },
	race = "venom",
	corpse = 105,
	prey = false,

	bestiary = {
		number = 265, class = "slime", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Deep in the Pits of Inferno, in Verminor's throne room. Also in the Demon Forge (The Vats and The Hive).",
	},

	steady = 70,
	avoids = { "fire" },

	says = { "Blubb." },

	resists = { energy = 20, earth = 100, fire = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 473 }, over_time = { condition = "poison", total = 450, every = 4 } },
		{ element = "earth", damage = { 150, 200 }, chance = 20, range = 7, missile = "poison" },
		{ element = "earth", damage = { 350, 390 }, chance = 15, radius = 3, effect = "poison area" },
		{ element = "death", damage = { 220, 270 }, chance = 15, radius = 3, effect = "small clouds" },
	},

	armor = 48, mitigation = 2.09,
	defenses = {
		{ heals = { 250, 350 }, chance = 20, effect = "blue magic" },
		{ becomes = { monster = "rat", lasts = 6 }, every = 5, chance = 10, effect = "blue magic" },
		{ becomes = { monster = "larva", lasts = 6 }, every = 5, chance = 10, effect = "blue magic" },
		{ becomes = { monster = "scorpion", lasts = 6 }, every = 5, chance = 10, effect = "blue magic" },
		{ becomes = { monster = "slime", lasts = 6 }, every = 5, chance = 10, effect = "blue magic" },
	},
})
