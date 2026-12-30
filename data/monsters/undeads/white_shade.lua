monster("White Shade", {
	health = 260, experience = 120, speed = 80,
	outfit = { look = 560 },
	race = "undead",
	corpse = 19059,
	prey = false,

	bestiary = {
		number = 962, class = "undead", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Drefia.",
	},

	prefers = { nearest = 100 },
	distance = 4,

	says = {
		"Leave this place... save yourself...",
		"The dark ones.. must be stopped... unholy, twisted, EVIL!",
		"No... don't go further stranger... danger lies in every step...",
	},

	loot = {
		{ "white piece of cloth", chance = 3.37 },
		{ "stone skin amulet", chance = 1.14 },
	},

	resists = { physical = 95, earth = 100, ["life drain"] = 100, drown = 100, holy = -10, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 8 } },
		{ element = "life drain", damage = { 4, 6 }, chance = 20, range = 7, effect = "yalahari ghost", missile = "sudden death" },
		{ slows = { by = 0.4, lasts = 3 }, chance = 5, radius = 4, effect = "hit area" },
	},

	armor = 10, defense = 15, mitigation = 0.8,
	defenses = {
		{ invisible = 10, chance = 5, effect = "blue magic" },
	},
})
