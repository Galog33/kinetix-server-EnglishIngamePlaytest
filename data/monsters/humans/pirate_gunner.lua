-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Pirate Gunner", {
	health = 68, experience = 80, speed = 75,
	outfit = { look = 97 },
	corpse = 53100,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 2777, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Aragonia, Goroma.",
	},

	distance = 4, avoids = { "fire", "energy", "poison" },

	loot = {
		{ 3031, chance = 79.75, count = 16 }, -- gold coin
		{ "health potion", chance = 25.5 },
		{ "throwing knife", chance = 8.94, count = 3 },
		{ "gold tooth", chance = 5.25 },
		{ "sabre", chance = 1.97 },
		{ 2920, chance = 1.34 }, -- torch
		{ "pirate shirt", chance = 0.97 },
		{ "peg leg", chance = 0.13 },
		{ "eye patch", chance = 0.1 },
		{ "hook", chance = 0.06 },
	},

	resists = { physical = -5, energy = -5, earth = 5, fire = 5, ice = -5, death = -5 },

	attacks = {
		{ "melee", damage = { 0, 12 } },
		{ element = "physical", damage = { 0, 25 }, chance = 25, range = 7, missile = "large rock", effect = "explosion hit" },
	},

	armor = 2, defense = 5, mitigation = 0.12,
})
