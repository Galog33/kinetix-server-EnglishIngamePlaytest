-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Infernoid Spiritual", {
	health = 102, experience = 120, speed = 92,
	outfit = { look = 243 },
	race = "fire",
	corpse = 53108,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 2789, class = "elemental", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Crimson Court.",
	},

	avoids = { "energy" },

	loot = {
		{ 3031, chance = 75.69, count = 22 }, -- gold coin
		{ 3449, chance = 31.71, count = 9 }, -- burst arrow
		{ "mana potion", chance = 25.92 },
		{ "health potion", chance = 14.72 },
		{ "infernoid ember", chance = 8.2 },
		{ "fire mushroom", chance = 3.18 },
		{ "coal", chance = 0.41 },
		{ "might ring", chance = 0.07 },
	},

	resists = { energy = -10, fire = 30, ice = -10, death = 5 },

	attacks = {
		{ "melee", damage = { 0, 25 } },
		{ element = "fire", damage = { 5, 20 }, chance = 18, radius = 2, effect = "fire area" },
	},

	armor = 3, defense = 5, mitigation = 0.2,
})
