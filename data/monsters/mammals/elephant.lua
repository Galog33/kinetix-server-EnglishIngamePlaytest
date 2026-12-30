monster("Elephant", {
	health = 320, experience = 160, speed = 95,
	outfit = { look = 211 },
	corpse = 6052,
	mana = 500, summonable = true, convinceable = true, illusionable = true,

	bestiary = {
		number = 211, class = "mammal", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "East of Port Hope close to Grizzly Adams, deep in the jungle, Arena and Zoo Quarter, Mammoth Shearing Factory.",
	},

	prefers = { nearest = 70, most_harmful = 30 },
	avoids = { "fire", "energy", "poison" },

	says = { "Hooooot-Toooooot!", "Tooooot!", "Trooooot!" },

	loot = {
		{ "meat", chance = 39, count = 4 },
		{ "ham", chance = 30, count = 3 },
		{ "tusk", chance = 1, count = 2 },
		{ "tusk shield", chance = 0.14 },
	},

	resists = { physical = 10, energy = -10, ice = 20 },

	attacks = {
		{ "melee", damage = { 0, 100 } },
	},

	armor = 20, defense = 25, mitigation = 0.64,
})
