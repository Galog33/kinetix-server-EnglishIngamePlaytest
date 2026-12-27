monster("Tarnished Spirit", {
	health = 150, experience = 120, speed = 80,
	outfit = { look = 566 },
	race = "undead",
	corpse = 19049,
	illusionable = true, prey = false,

	bestiary = {
		number = 976, class = "undead", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Drefia.",
	},

	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	says = { "Huh!" },

	loot = {
		{ 2828, chance = 1.31 }, -- book
		{ 3049, chance = 0.18 }, -- stealth ring
		{ "morning star", chance = 10.61 },
		{ "combat knife", chance = 7.002 },
		{ "ancient shield", chance = 0.86 },
		{ "cape", chance = 8.8 },
		{ "shadow herb", chance = 14.4 },
		{ "white piece of cloth", chance = 1.94 },
		{ "ghostly tissue", chance = 1.87 },
	},

	resists = { physical = 100, earth = 100, ["life drain"] = 100, drown = 100, death = 100 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 0, 80 } },
		{ element = "life drain", damage = { 20, 45 }, chance = 15, range = 1, effect = "red magic" },
	},

	armor = 10, defense = 5, mitigation = 0.51,
})
