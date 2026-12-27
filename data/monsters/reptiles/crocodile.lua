monster("Crocodile", {
	health = 105, experience = 40, speed = 78,
	outfit = { look = 119 },
	corpse = 6046,
	mana = 350, summonable = true, convinceable = true, illusionable = true,

	bestiary = {
		number = 119, class = "reptile", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "In the crocodile cave and the jungle east of Port Hope as well as the swamp to the north, Fenrock, Arena and Zoo Quarter, Trade Quarter, Talahu, also located on Meriana and Laguna Islands.",
	},

	retarget = false,
	prefers = { nearest = 70, most_harmful = 30 },
	flees_below = 10,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "gold coin", chance = 50, count = 10 },
		{ "ham", chance = 40 },
		{ "crocodile boots", chance = 0.1 },
		{ "piece of crocodile leather", chance = 20.18 },
	},

	resists = { physical = -10, energy = -5, earth = 20, fire = -10, ice = 10 },

	attacks = {
		{ "melee", damage = { 0, 40 } },
	},

	armor = 13, defense = 15, mitigation = 0.13,
})
