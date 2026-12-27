monster("Cyclops Smith", {
	health = 435, experience = 255, speed = 102,
	outfit = { look = 277 },
	corpse = 656,
	mana = 695, convinceable = true, illusionable = true,

	bestiary = {
		number = 389, class = "giant", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Cyclopolis second floor and below, Mistrock, Mount Sternum, Cyclops Camp second floor and in the Cyclops version of the Forsaken Mine.",
	},

	prefers = { nearest = 70, most_harmful = 30 },
	steady = 95,
	avoids = { "fire", "energy", "poison" },

	says = { "Outis emoi g' onoma.", "Whack da humy!", "Ai humy phary ty kaynon" },

	loot = {
		{ "gold coin", chance = 82.92, count = 70 },
		{ 3093, chance = 0.09 }, -- club ring
		{ "battle axe", chance = 5.45 },
		{ "double axe", chance = 0.88 },
		{ "battle hammer", chance = 5.2 },
		{ "heavy machete", chance = 2 },
		{ "dark helmet", chance = 0.2 },
		{ "plate shield", chance = 2 },
		{ "battle shield", chance = 6.19 },
		{ "meat", chance = 49.95 },
		{ 7398, chance = 0.14 }, -- cyclops trophy
		{ "spiked squelcher", chance = 0.15 },
		{ "strong health potion", chance = 0.39 },
		{ "cyclops toe", chance = 10.28 },
	},

	resists = { energy = 20, earth = -10, fire = 10, holy = 20, death = -5 },

	attacks = {
		{ "melee", damage = { 0, 150 } },
		{ element = "physical", damage = { 0, 70 }, chance = 10, range = 7, missile = "whirling club" },
		{ drunk = 4, chance = 10, effect = "stun", missile = "whirling club" },
	},

	armor = 28, defense = 25, mitigation = 0.96,
})
