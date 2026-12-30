monster("Terrified Elephant", {
	health = 320, experience = 160, speed = 105,
	outfit = { look = 211 },
	corpse = 6052,
	mana = 500, convinceable = true, prey = false,

	bestiary = {
		number = 771, class = "mammal", kills = { 25, 250, 500 }, points = 15, stars = 2, occurrence = "uncommon",
		places = "East of Port Hope, close to the Deeper Banuta shortcut, Mapper Coords128.84127.16872texthere.",
	},

	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "Hooooot-Toooooot!", "Tooooot!", "Trooooot!" },

	loot = {
		{ "meat", chance = 40, count = 4 },
		{ "ham", chance = 27, count = 3 },
		{ "tusk", chance = 8.51, count = 2 },
		{ "tusk shield", chance = 0.08 },
	},

	resists = { physical = 10, energy = -10, ice = 20 },

	attacks = {
		{ "melee", damage = { 0, 100 } },
	},

	armor = 20, mitigation = 0.64,
	defenses = {
		{ hastens = { by = 0.8, lasts = 5 }, chance = 15 },
	},
})
