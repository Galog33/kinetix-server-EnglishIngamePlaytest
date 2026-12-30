monster("Insectoid Worker", {
	health = 950, experience = 650, speed = 120,
	outfit = { look = 403 },
	race = "venom",
	corpse = 12525,
	pushes_creatures = false,

	bestiary = {
		number = 796, class = "vermin", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Hive, Hive Outpost.",
	},

	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	says = { "Klk! Klk!", "Chrrr! Chrr!" },

	loot = {
		{ "gold coin", count = 90 },
		{ "small emerald", chance = 2.88 },
		{ "epee", chance = 0.56 },
		{ "health potion", chance = 5.09 },
		{ "compound eye", chance = 15.38 },
		{ 14225, chance = 14.99 }, -- dung ball
	},

	resists = { physical = 5, energy = -5, earth = 100, fire = -10, ice = -10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 163 }, over_time = { condition = "poison", total = 160, every = 4 } },
	},

	armor = 30, defense = 15, mitigation = 1.44,
})
