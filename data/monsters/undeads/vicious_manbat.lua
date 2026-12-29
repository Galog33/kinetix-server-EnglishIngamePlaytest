monster("Vicious Manbat", {
	health = 1700, experience = 1200, speed = 105,
	outfit = { look = 554, addons = 1 },
	corpse = 18949,
	prey = false,

	bestiary = {
		number = 959, class = "undead", kills = { 2, 3, 5 }, points = 50, stars = 3, occurrence = "very rare",
		places = "Deep under Drefia.",
	},

	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },
	steady = 70,

	loot = {
		{ "gold coin", chance = 50, count = 100 },
	},

	resists = { physical = 5, energy = 5, earth = 100, fire = -10, ice = 20, holy = -10, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 215 } },
		{ element = "physical", damage = { 100, 250 }, chance = 15, radius = 3, effect = "hit area" },
		{ hastens = { by = 0, lasts = 10 }, chance = 15, radius = 1, effect = "bats", aim = "target" },
		-- bleed
		{ over_time = { condition = "bleeding", total = { 400, 600 }, every = 2 }, chance = 20, radius = 2, effect = "blood" },
	},

	armor = 44, defense = 35, mitigation = 1.21,
})
