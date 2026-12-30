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
		{ "gold coin", chance = 100, count = 100 },
		{ "tooth file", chance = 10.3 },
		{ "strong mana potion", chance = 9.92 },
		{ "small ruby", chance = 9.16, count = 2 },
		{ "strong health potion", chance = 8.78 },
		{ "vampire teeth", chance = 7.63 },
		{ "blood preservation", chance = 5.34 },
		{ "bat wing", chance = 4.2 },
		{ "emerald bangle", chance = 1.15 },
		{ "vampire shield", chance = 0.763 },
		{ 3039, chance = 0.763 }, -- red gem
		{ "stone skin amulet", chance = 0.18 }, -- ASSUMED(15.40): the chance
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

	armor = 44, defense = 35, mitigation = 1.91,
})
