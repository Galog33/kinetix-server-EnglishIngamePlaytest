monster("Frost Giantess", {
	health = 275, experience = 150, speed = 97,
	outfit = { look = 265 },
	corpse = 7330,
	mana = 490, summonable = true, convinceable = true, illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 334, class = "giant", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Tyrsung (in the Jotunar mountain), Formorgar Glacier (single spawn), Mammoth Shearing Factory, Chyllfroest.",
	},

	prefers = { nearest = 70, most_harmful = 30 },
	distance = 4, steady = 60,
	avoids = { "fire", "energy", "poison" },

	says = {
		"Ymirs Mjalle!",
		"No run so much, must stay fat!",
		"Hï¿½rre Sjan Flan!",
		"Damned fast food.",
		"Come kiss the cook!",
	},

	loot = {
		{ "small stone", chance = 10.36, count = 3 },
		{ "gold coin", chance = 80, count = 40 },
		{ 3093, chance = 0.07 }, -- club ring
		{ "short sword", chance = 7.96 },
		{ "dark helmet", chance = 0.17 },
		{ "battle shield", chance = 1.49 },
		{ "ham", chance = 20.99, count = 2 },
		{ "shard", chance = 0.1 },
		{ 7441, chance = 2.008 }, -- ice cube
		{ "norse shield", chance = 0.32 },
		{ "mana potion", chance = 0.95 },
		{ "frost giant pelt", chance = 4.8 },
	},

	resists = { energy = -10, fire = 20, ice = 100, holy = 10, death = -3 },

	attacks = {
		{ "melee", damage = { 0, 60 } },
		{ element = "physical", damage = { 0, 90 }, chance = 30, range = 7, missile = "large rock" },
	},

	armor = 20, defense = 15, mitigation = 1.05,
	defenses = {
		{ hastens = { by = 0.3, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
