monster("Cyclops Drone", {
	health = 325, experience = 200, speed = 99,
	outfit = { look = 280 },
	corpse = 771,
	mana = 525, convinceable = true, illusionable = true,

	bestiary = {
		number = 391, class = "giant", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Cyclopolis, Mount Sternum, Mistrock and in the Cyclops version of the Forsaken Mine.",
	},

	prefers = { nearest = 70, most_harmful = 30 },
	steady = 95,
	avoids = { "fire", "energy", "poison" },

	says = { "Fee! Fie! Foe! Fum!", "Luttl pest!", "Me makking you pulp!", "Humy tasy! Hum hum!" },

	loot = {
		{ "gold coin", chance = 82, count = 30 },
		{ 3093, chance = 0.09 }, -- club ring
		{ "halberd", chance = 0.68 },
		{ "short sword", chance = 8 },
		{ "dark helmet", chance = 0.19 },
		{ "plate shield", chance = 2 },
		{ "battle shield", chance = 1.6 },
		{ "meat", chance = 50.43, count = 2 },
		{ 7398, chance = 0.12 }, -- cyclops trophy
		{ "strong health potion", chance = 0.52 },
		{ "cyclops toe", chance = 6.75 },
	},

	resists = { energy = 10, earth = -10, ice = 20, holy = 20, death = -5 },

	attacks = {
		{ "melee", damage = { 0, 105 } },
		{ element = "physical", damage = { 0, 80 }, chance = 35, range = 7, missile = "large rock" },
	},

	armor = 25, defense = 20, mitigation = 0.72,
})
