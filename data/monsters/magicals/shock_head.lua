monster("Shock Head", {
	health = 4200, experience = 2300, speed = 136,
	outfit = { look = 579 },
	corpse = 20058,

	bestiary = {
		number = 1004, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Sparsely in eastern Lower Roshamuu and southern Guzzlemaw Valley.",
	},

	steady = 80,
	avoids = { "energy" },

	says = { "<brrzz>", "Thun... Thun... THUNDER!" },

	loot = {
		{ "small sapphire", chance = 5 },
		{ 3031, chance = 92, count = 200 }, -- gold coin
		{ "royal helmet", chance = 0.27 },
	},

	resists = { physical = 10, energy = 10, earth = 100, fire = 100, ice = 25, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 798 } },
		{ element = "death", damage = { 200, 300 }, chance = 15, length = 5, spread = 2, effect = "black smoke" },
		{ slows = { by = 0.8, lasts = 7.5 }, chance = 15, length = 8, effect = "purple energy" },
		{ element = "physical", damage = { 0, 350 }, chance = 20, radius = 4, effect = "stones", missile = "earth", aim = "target" },
		{ "shock head skill reducer 1", chance = 5, range = 5 },
		{ "shock head skill reducer 2", chance = 5 },
	},

	armor = 78, defense = 30, mitigation = 2.76,
	defenses = {
		{ heals = { 250, 350 }, chance = 15, effect = "insects" },
	},
})
