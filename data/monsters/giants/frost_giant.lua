monster("Frost Giant", {
	health = 270, experience = 150, speed = 95,
	outfit = { look = 257 },
	corpse = 7330,
	mana = 490, convinceable = true, pushes_creatures = false,

	bestiary = {
		number = 324, class = "giant", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Tyrsung (in the Jotunar mountain), Formorgar Glacier (single spawn), Mammoth Shearing Factory, Chyllfroest.",
	},

	prefers = { nearest = 70, most_harmful = 30 },
	steady = 80,
	avoids = { "fire", "energy", "poison" },

	says = {
		"Hmm Humansoup!",
		"Stand still ya tasy snack!",
		"Joh Thun!",
		"Hörre Sjan Flan!",
		"Bröre Smöde!",
		"Forle Bramma",
	},

	loot = {
		{ "gold coin", chance = 82, count = 40 },
		{ 3093, chance = 0.13 }, -- club ring
		{ "halberd", chance = 0.56 },
		{ "short sword", chance = 8.14 },
		{ "dark helmet", chance = 0.18 },
		{ "battle shield", chance = 1.35 },
		{ "meat", chance = 4.97, count = 2 },
		{ "shard", chance = 0.06 },
		{ 7441, chance = 2.18 }, -- ice cube
		{ "norse shield", chance = 0.25 },
		{ "health potion", chance = 0.819 },
		{ "frost giant pelt", chance = 5 },
	},

	resists = { ice = 100 },

	attacks = {
		{ "melee", damage = { 0, 110 } },
		{ element = "physical", damage = { 0, 90 }, chance = 15, range = 7, missile = "large rock" },
	},

	armor = 22, defense = 20, mitigation = 0.46,
	defenses = {
		{ hastens = { by = 0.3, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
