monster("Assassin", {
	health = 175, experience = 105, speed = 112,
	outfit = { look = 152, head = 95, body = 95, legs = 95, feet = 95, addons = 3 },
	corpse = 18046,
	mana = 450, convinceable = true, illusionable = true,

	bestiary = {
		number = 224, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Dark Cathedral, Trade Quarter, Factory Quarter, Foreigner Quarter.",
	},

	retarget = false,
	prefers = { nearest = 70, weakest = 20, most_harmful = 10 },
	avoids = { "fire", "energy", "poison" },

	says = { "You are on my deathlist!", "Die!", "Feel the hand of death!" },

	loot = {
		{ "gold coin", chance = 83.21, count = 50 },
		{ 2920, chance = 29.98, count = 2 }, -- torch
		{ "knife", chance = 9.5 },
		{ "gold coin", chance = 7.25, count = 14 },
		{ "throwing star", chance = 7.13, count = 14 },
		{ "viper star", chance = 4.2, count = 7 },
		{ "combat knife", chance = 4 },
		{ "steel helmet", chance = 3.23 },
		{ "plate shield", chance = 1.9 },
		{ "battle shield", chance = 1.6 },
		{ "steel shield", chance = 0.97 },
		{ "leopard armor", chance = 0.48 },
		{ "horseman helmet", chance = 0.23 },
		{ "small diamond", chance = 0.22 },
	},

	resists = { physical = -10, death = -5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 120 } },
		{ element = "physical", damage = { 0, 40 }, chance = 15, range = 7, missile = "throwing star" },
		-- poison
		{ over_time = { condition = "poison", total = { 120, 160 }, every = 2 }, chance = 10, range = 7, effect = "poison area", missile = "poison" },
	},

	armor = 17, defense = 15, mitigation = 1.65,
	defenses = {
		{ invisible = 10, chance = 10, effect = "blue magic" },
	},
})
